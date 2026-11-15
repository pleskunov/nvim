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

--- Defines a mapping function bound to a buffer.
---@param buf integer
---@param prefix string?
---@return function
local function for_buffer(buf, prefix)
  prefix = prefix or 'NONE'

  return function(modes, lhs, rhs, desc)
    map(modes, lhs, rhs, {
      buffer = buf,
      desc = desc and (prefix .. ': ' .. desc) or nil,
    })
  end
end

M.map = map
M.for_buffer = for_buffer

return M
