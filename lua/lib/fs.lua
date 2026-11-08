local M = {}

--- Creates a directory, including missing parents.
--- @param path string
--- @return boolean
local function mkdir(path)
  if vim.fn.isdirectory(path) == 1 then
    return true
  end

  return vim.fn.mkdir(path, "p") == 1
end

M.mkdir = mkdir

return M
