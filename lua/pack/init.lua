local M = {}

local specs = require('pack.specs')
local hooks = require('pack.hooks')
local opts = { confirm = false, load = false }

function M.setup()
  vim.api.nvim_create_autocmd('PackChanged', { callback = hooks })
  vim.pack.add(specs, opts)
end

return M
