local loaded, telescope = pcall(require, 'telescope')
if not loaded then
  return
end

local action_layout = require("telescope.actions.layout")
local builtin = require('telescope.builtin')
local key = require('lib.key')

-- Keymaps
key.map('n', '<leader>sf', builtin.find_files, { desc = 'Telescope: [s]earch [f]iles' })
key.map('n', '<leader>sg', builtin.live_grep, { desc = 'Telescope: [s]earch with [g]rep' })
key.map('n', '<leader>fb', builtin.buffers, { desc = 'Telescope: [f]ind [b]uffers' })
key.map('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope [f]ind [h]elp [t]ags' })
key.map('n', '<leader>sw', function()
    builtin.grep_string({ search = vim.fn.expand('<cword>') })
  end,
  { desc = 'Telescope: [s]earch current [w]ord' }
)
key.map('n', '<leader>sW', function()
    builtin.grep_string({ search = vim.fn.expand('<cWORD>') })
  end,
  { desc = 'Telescope: [s]earch current [W]ORD' }
)

telescope.setup {
  defaults = {
    prompt_prefix = '?',
    selection_caret = '>',
    file_ignore_patterns = { '.git/', 'build/', '.vs/', 'node_modules' },
    extensions = {
      fzf = {
        fuzzy = true,                    -- false will only do exact matching
        override_generic_sorter = true,  -- override the generic sorter
        override_file_sorter = true,     -- override the file sorter
        case_mode = 'smart_case',        -- or "ignore_case" or "respect_case" (default)
      }
    },
    mappings = {
      n = {
        ['<M-p>'] = action_layout.toggle_preview,
      },
      i = {
        ['<C-u>'] = false,  -- Ctrl + u to clear the promopt
        ['<C-d>'] = false,
        ['<M-p>'] = action_layout.toggle_preview, -- Alt + p to toggle the preview window
      }
    }
  },
  -- Show hidden "dot" files, but ignore .git
  pickers = {
    find_files = {
      find_command = {'rg', '--files', '--hidden', '-g', '!.git' },
    }
  }
}

-- Enable telescope fzf native, if installed
pcall(telescope.load_extension, 'fzf')
