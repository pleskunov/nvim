-- Autocommands

local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

local group = augroup('CustomAutoCmds', { clear = true })

-- Do not comment new lines
autocmd('BufEnter', {
  group = group,
  pattern = '*',
  command = 'set fo-=c fo-=r fo-=o'
})

-- Highlight on yank
autocmd('TextYankPost', {
  group = group,
  callback = function()
    vim.hl.hl_op({ higroup = 'IncSearch', timeout = 300 })
  end,
})

-- Enable wrap, linebreaks and spell check for text files
autocmd("FileType", {
	group = group,
	pattern = { "markdown", "text", "gitcommit" },
	callback = function()
		vim.opt_local.wrap = true
		vim.opt_local.linebreak = true
		vim.opt_local.spell = true
	end,
})
