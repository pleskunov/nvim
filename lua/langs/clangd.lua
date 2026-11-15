-- https://clangd.llvm.org/extensions.html#switch-between-sourceheader
local function switch_source_header(bufnr, client)
  local method_name = 'textDocument/switchSourceHeader'
  ---@diagnostic disable-next-line:param-type-mismatch
  if not client or not client:supports_method(method_name) then
    return vim.notify(('method %s is not supported by any servers active on the current buffer'):format(method_name))
  end
  local params = vim.lsp.util.make_text_document_params(bufnr)
  ---@diagnostic disable-next-line:param-type-mismatch
  client:request(method_name, params, function(err, result)
    if err then
      vim.notify('Clangd: ' .. (err.message or tostring(err)), vim.log.levels.ERROR)
      return
    end
    if not result or result == '' then
      vim.notify('corresponding file cannot be determined')
      return
    end
    vim.cmd.edit(vim.uri_to_fname(result))
  end, bufnr)
end

return {
  cmd = {
    --'clangd',
    '/opt/homebrew/opt/llvm/bin/clangd',
    -- '--background-index',
    -- '--clang-tidy',
    -- '--header-insertion=never',
    -- '--completion-style=detailed',
    '--query-driver=/opt/homebrew/opt/llvm/bin/clang++'
  },
  filetypes = { 'c', 'cpp', 'objc', 'objcpp' },
  root_markers = { 'compile_commands.json', '.clangd', 'configure.ac', 'Makefile', '.git' },
  -- init_options = {
  --     fallbackFlags = { '-std=c23' }, -- Default to C23
  -- },
  get_language_id = function(_, ftype)
    local t = { objc = 'objective-c', objcpp = 'objective-cpp', cuda = 'cuda-cpp' }
    return t[ftype] or ftype
  end,
  capabilities = {
    textDocument = {
      completion = { editsNearCursor = true }
    }
  },
  on_attach = function(client, buf)
    local map = require('lib.key').for_buffer(buf, 'Clangd')
    map('n', '<leader>ch', function() switch_source_header(buf, client) end, 'Switch source/header')
  end
}
