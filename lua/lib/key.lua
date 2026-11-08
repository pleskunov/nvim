local M = {}

--- Defines a mapping of keycodes to a function or keycodes.
--- @param modes string|string[]
--- @param lhs string 
--- @param rhs string|function
--- @param opts vim.keymap.set.Opts?
local function map(modes, lhs, rhs, opts)
  local options = { noremap = true, silent = true }
  if opts then
    options = vim.tbl_extend('force', options, opts)
  end
  vim.keymap.set(modes, lhs, rhs, options)
end

M.map = map

return M
