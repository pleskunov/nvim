-- Options

local o = vim.o
local g = vim.g

-- Editing
o.scrolloff = 10
o.sidescrolloff = 10
o.wrap = false
o.tabstop = 2
o.softtabstop = 2
o.shiftwidth = 2
o.expandtab = true
o.autoindent = true
o.smartindent = false -- tree-sitter takes care of this

-- Search
o.ignorecase = true
o.smartcase = true
o.hlsearch = true
o.incsearch = false
o.showmatch = true

-- UI
o.termguicolors = true
o.showmode = false
o.cmdheight = 1
o.number = true
o.relativenumber = true
o.cursorline = true
o.signcolumn = 'yes'
o.colorcolumn = '120'
vim.opt.shortmess:append 'sI'
o.pumheight = 20
o.pumblend = 10
o.winblend = 0
o.completeopt = { "menuone", "noselect" }

-- Behavior
o.autoread = true
o.autowrite = false
o.updatetime = 300 -- faster cursor hold
o.timeoutlen = 500
o.ttimeoutlen = 50
o.backspace = { "start", "eol", "indent" }
o.clipboard = 'unnamedplus'
o.mouse = 'a'
o.errorbells = false
o.splitbelow = true
o.splitright = true
o.autochdir = false
o.selection = "inclusive"

-- Remote plugins (disable all of them)
g.loaded_python3_provider = 0
g.loaded_ruby_provider = 0
g.loaded_perl_provider = 0
g.loaded_node_provider = 0
