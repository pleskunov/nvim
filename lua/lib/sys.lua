local M = {}

--- Executes a system command synchronously.
--- @param cmd string[]
--- @param cwd string?
local function exec(cmd, cwd)
  local result = vim.system(cmd, { cwd = cwd, text = true }):wait()

  if result.code ~= 0 then
    error(string.format("Command failed: %s\n%s", table.concat(cmd, " "), result.stderr or ""))
  end
end

M.exec = exec

return M
