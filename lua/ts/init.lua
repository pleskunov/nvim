local M = {}

local function configure()
  -- Associate the NASM parser with the asm filetype
  vim.treesitter.language.register('nasm', 'asm')

  vim.api.nvim_create_autocmd('FileType', {
    pattern = {
      'c',
      'cpp',
      'lua',
      'rust',
      'asm',
      'python'
    },
    callback = function(args)
      -- Enable syntax highlighting
      vim.treesitter.start(args.buf)
    end,
  })
end

M.configure = configure

return M
