local status, _ = pcall(require, 'which-key')
if not status then
  return
end

vim.keymap.set('n', '<leader>?',
  function()
    require('which-key').show({ global = false })
  end,
  { desc = 'Buffer Local Keymaps' }
)
