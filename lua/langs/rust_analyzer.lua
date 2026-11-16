local function expand_macro(buf, client)
  --- @type string
  local method_name = "rust-analyzer/expandMacro"

  if not client or client:is_stopped() or not vim.lsp.buf_is_attached(buf, client.id) then
    vim.notify("rust-analyzer is not attached to this buffer", vim.log.levels.WARN)
    return
  end

  local params = vim.lsp.util.make_position_params(0, client.offset_encoding)

  local handler = function(err, result)
    if err then
      vim.notify("Macro expansion failed: " .. err.message, vim.log.levels.ERROR)
      return
    end

    if not result or not result.expansion then
      vim.notify("No macro found at cursor", vim.log.levels.WARN)
      return
    end

    local output_buf = vim.api.nvim_create_buf(false, true)
    vim.bo[output_buf].filetype = "rust"
    vim.bo[output_buf].buftype = "nofile"
    vim.bo[output_buf].bufhidden = "wipe"
    vim.bo[output_buf].swapfile = false
    vim.api.nvim_buf_set_name(output_buf, ('rust-macro://%d'):format(output_buf))
    vim.api.nvim_buf_set_lines(output_buf, 0, -1, false, vim.split(result.expansion, "\n", { plain = true }))
    vim.bo[output_buf].modifiable = false
    vim.bo[output_buf].readonly = true
    vim.cmd("vsplit")
    vim.api.nvim_win_set_buf(0, output_buf)
  end

  client:request(method_name, params, handler, buf)
end

return {
  cmd = { 'rust-analyzer' },
  filetypes = { 'rust' },
  root_markers = { 'Cargo.toml', 'rust-project.json', '.git' },
  settings = {
    ['rust-analyzer'] = {
      lens = {
        enable = true,
        implementations = { enable = true },
        debug = { enable = true },
        references = {
          adt = { enable = true },
          enumVariant = { enable = true },
          method = { enable = true },
          trait = { enable = true },
        },
        run = { enable = true },
        updateTest = { enable = true },
      },
    },
  },

  before_init = function(init_params, config)
    -- See https://github.com/rust-lang/rust-analyzer/blob/eb5da56d839ae0a9e9f50774fa3eb78eb0964550/docs/dev/lsp-extensions.md?plain=1#L26
    if config.settings and config.settings['rust-analyzer'] then
      init_params.initializationOptions = config.settings['rust-analyzer']
    end
  end,
  on_attach = function(client, buf)
    local map = require('lib.key').for_buffer(buf, 'Rust')
    map('n', '<leader>me', function () expand_macro(buf, client) end, '[M]acro [E]xpansion')
  end
}
