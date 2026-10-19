# Tools
TS   ?= tree-sitter
NVIM ?= nvim

# Platform
OS := $(shell uname -s)

ifeq ($(OS),Darwin)
    EXT := dylib
else ifeq ($(OS),Linux)
    EXT := so
else
    $(error Unsupported operating system: $(OS))
endif

# Detect ABI once, unless explicitly overridden.
# Override: make ABI=14
ifeq ($(origin ABI),undefined)
ABI := $(shell $(NVIM) --headless --clean \
    -c 'lua io.write(vim.treesitter.language_version)' \
    -c 'qa!' 2>/dev/null)
endif

ifeq ($(strip $(ABI)),)
$(error Cannot detect Tree-sitter ABI from $(NVIM))
endif

# Discover grammars
GRAMMARS := $(wildcard grammars/tree-sitter-*/grammar.js)
LANGUAGES := $(patsubst grammars/tree-sitter-%/grammar.js,%,$(GRAMMARS))
PARSERS := $(addprefix parser/,$(addsuffix .$(EXT),$(LANGUAGES)))

# Track ABI changes
ABI_STAMP := parser/.abi-$(ABI)

.DEFAULT_GOAL := all

.PHONY: all clean rebuild info
.DELETE_ON_ERROR:

all: $(PARSERS)

# Update ABI stamp when the target ABI changes.
$(ABI_STAMP):
	@mkdir -p parser
	@rm -f parser/.abi-*
	@touch "$@"

# Generate and compile parsers.
# Automatically track additional JS files and external scanners.
.SECONDEXPANSION:

parser/%.$(EXT): grammars/tree-sitter-%/grammar.js \
    $$(wildcard grammars/tree-sitter-$$*/*.js \
                grammars/tree-sitter-$$*/tree-sitter.json \
                grammars/tree-sitter-$$*/src/scanner.c \
                grammars/tree-sitter-$$*/src/scanner.cc) \
    $(ABI_STAMP)
	@mkdir -p parser
	@echo "Building $* (ABI $(ABI), $(OS))"
	@cd grammars/tree-sitter-$* && $(TS) generate --abi $(ABI)
	@cd grammars/tree-sitter-$* && CC="$(CC)" $(TS) build -o "$(abspath $@)"

# C++ grammar depends on the C grammar.
parser/cpp.$(EXT): grammars/tree-sitter-c/grammar.js

info:
	@echo "Platform : $(OS)"
	@echo "Compiler : $(CC)"
	@echo "Neovim   : $(NVIM)"
	@echo "ABI      : $(ABI)"
	@echo "Grammars : $(LANGUAGES)"
	@echo "Extension: $(EXT)"

clean:
	rm -f parser/*.so parser/*.dylib parser/.abi-*

rebuild:
	$(MAKE) clean
	$(MAKE) all
