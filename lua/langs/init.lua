local M = {}

local blink = require('blink.cmp')
local tsc = require('telescope.builtin')

--- Configures neovim to use LSP servers.
local function configure()
  vim.diagnostic.config({
    virtual_text = true,
    severity_sort = true,
    signs = {
      text = {
        [vim.diagnostic.severity.ERROR] = 'E',
        [vim.diagnostic.severity.WARN] = 'W',
        [vim.diagnostic.severity.INFO] = 'I',
        [vim.diagnostic.severity.HINT] = 'H',
      }
    }
  })

  local highlight_augroup = vim.api.nvim_create_augroup('CustomLspAutoCmds.Highlights', { clear = false })

  vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('CustomLspAutoCmds.Attach', {}),
    callback = function(args)
      local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
      local buf = args.buf
      local map = require('lib.key').for_buffer(buf, 'LSP')

      map('n', 'K',           vim.lsp.buf.hover,                  'Hover Doc')
      map('n', 'gd',          vim.lsp.buf.definition,             '[G]oto [D]efinition')
      map('n', 'gD',          vim.lsp.buf.declaration,            '[G]oto [D]eclaration')
      map('n', 'gI',          vim.lsp.buf.implementation,         '[G]oto [I]mplementation')
      map('n', '<leader>D',   vim.lsp.buf.type_definition,        'Type [D]efinition')
      map('n', 'gr',          tsc.lsp_references,                 '[G]oto [R]eferences')
      map('n', '<C-k>',       vim.lsp.buf.signature_help,         'Signature Doc')
      map('n', '<leader>df',  vim.diagnostic.open_float,          '[D]iagnostics [F]loat')
      map('n', '<leader>rn',  vim.lsp.buf.rename,                 '[R]e[n]ame')
      map('n', '<leader>ca',  vim.lsp.buf.code_action,            '[C]ode [A]ction')
      map('n', '<leader>ds',  tsc.lsp_document_symbols,           '[D]ocument [S]ymbols')
      map('n', '<leader>ws',  tsc.lsp_dynamic_workspace_symbols,  '[W]orkspace [S]ymbols')

      if client:supports_method('textDocument/inlayHint', buf) then
        map('n', '<leader>ih', function()
            local filter = { bufnr = buf }
            local enabled = vim.lsp.inlay_hint.is_enabled(filter)
            vim.lsp.inlay_hint.enable(not enabled, filter)
          end,
          'Toggle [I]nlay [H]ints')
      end

      if client:supports_method('textDocument/documentHighlight', buf) then
        vim.api.nvim_clear_autocmds({
          group = highlight_augroup,
          buffer = buf,
        })
        vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
          buffer = buf,
          group = highlight_augroup,
          callback = vim.lsp.buf.document_highlight,
        })
        vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
          buffer = buf,
          group = highlight_augroup,
          callback = vim.lsp.buf.clear_references,
        })
      end
    end
  })

  vim.api.nvim_create_autocmd('LspDetach', {
    group = vim.api.nvim_create_augroup('CustomLspAutoCmds.Detach', { clear = true }),
    callback = function(args)
      local buf = args.buf
      local departing_id = args.data.client_id

      if not vim.api.nvim_buf_is_valid(buf) then
        return
      end

      -- Preserve highlighting if another client still provides it.
      for _, client in ipairs(vim.lsp.get_clients({ bufnr = buf })) do
        if client.id ~= departing_id
          and client:supports_method('textDocument/documentHighlight', buf)
        then
          return
        end
      end

      vim.api.nvim_clear_autocmds({ group = highlight_augroup, buffer = buf })
      vim.lsp.util.buf_clear_references(buf)
    end,
  })

  local servers = {
    'clangd',
    'lua_ls',
    'rust_analyzer',
    --'ruff',
    --'ty'
  }

  for _, name in ipairs(servers) do
    local config = vim.deepcopy(require('langs.' .. name))
    config.capabilities = blink.get_lsp_capabilities(config.capabilities)
    vim.lsp.config(name, config)
  end

  vim.lsp.enable(servers)
end

M.configure = configure

return M
