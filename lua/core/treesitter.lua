-- Associate the NASM parser with the asm filetype.
--vim.treesitter.language.register("nasm", "asm")

-- Enable native Tree-sitter highlighting.
vim.api.nvim_create_autocmd("FileType", {
  pattern = {
    "c",
    --"cpp",
    --"lua",
    --"rust",
    --"asm",
  },

  callback = function(args)
    vim.treesitter.start(args.buf)
  end,
})
