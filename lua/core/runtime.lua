-- Runtime environment

local fs = require("lib.fs")

local undo_dir = vim.fn.stdpath("state") .. "/undo"

fs.mkdir(undo_dir)

vim.opt.backup = false
vim.opt.writebackup = false
vim.opt.swapfile = false
vim.opt.undodir = undo_dir
vim.opt.undofile = true
