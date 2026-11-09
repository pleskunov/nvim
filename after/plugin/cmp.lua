local loaded, cmp = pcall(require, 'blink.cmp')
if not loaded then
  return
end

cmp.setup({
  fuzzy = {
    implementation = 'rust',
    prebuilt_binaries = {
      download = false -- Disable automatic prebuilt binary downloads
    }
  },
  keymap = {
    preset = 'default',
  },
  -- Just some eyecandies
  completion = {
    menu = {
      border = 'single',
      draw = {
        columns = {
          { 'label', 'label_description', gap = 1 },
          { 'kind_icon', 'kind', gap = 1 }
        },
      },
    },
    documentation = {
      auto_show = true,
      window = {
        border = 'single'
      }
    },
    -- Don't display a preview of the selected item
    ghost_text = { enabled = false }
  },
  -- Enabled sources
  sources = {
    default = {
      'lsp',
      'path',
      'buffer',
      'cmdline'
    }
  },
  -- Track position across the list of function parameters (experimental)
  signature = {
    enabled = true,
    window = {
      border = 'single'
    }
  }
})
