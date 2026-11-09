-- Associate the NASM parser with the asm filetype
vim.treesitter.language.register('nasm', 'asm')

vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'c', 'cpp', 'lua', 'rust', 'asm' },
  callback = function(args)
    -- Enable indentation (experimental, incompatibale with vim.opt.smartindent)
    vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    -- Enable syntax highlighting
    vim.treesitter.start(args.buf)
  end,
})
