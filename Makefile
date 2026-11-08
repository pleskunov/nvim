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
# Cons: this gets executed even on `make clean` which is not ideal.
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

# Generated Tree-sitter files
GENERATED := $(foreach lang,$(LANGUAGES), \
    grammars/tree-sitter-$(lang)/src/parser.c \
    grammars/tree-sitter-$(lang)/src/grammar.json \
    grammars/tree-sitter-$(lang)/src/node-types.json \
    grammars/tree-sitter-$(lang)/src/tree_sitter/parser.h \
    grammars/tree-sitter-$(lang)/src/tree_sitter/alloc.h \
    grammars/tree-sitter-$(lang)/src/tree_sitter/array.h)

# Track ABI changes
ABI_STAMP := parser/.abi-$(ABI)

.DEFAULT_GOAL := all

.PHONY: all clean purge rebuild info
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
	cd grammars/tree-sitter-$* && $(TS) generate --abi $(ABI)
	cd grammars/tree-sitter-$* && CC="$(CC)" $(TS) build -v -o "$(abspath $@)"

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

purge: clean
	rm -f $(GENERATED)

rebuild:
	$(MAKE) clean
	$(MAKE) all
