local colorscheme = 'tokyonight'

local loaded, scheme = pcall(require, colorscheme)
if not loaded then
  vim.notify('colorscheme ' .. colorscheme .. ' not found!')
  return
end

scheme.setup({
  style = 'storm',
  transparent = true,
})

vim.cmd.colorscheme(colorscheme)
