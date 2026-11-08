-- Key mappings

-- A: Alt
-- S: Shift
-- C: Ctrl

local g = vim.g
local key = require('lib.key')

key.map('n', '<Space>', '<Nop>')
key.map('v', '<Space>', '<Nop>')
g.mapleader = ' '
g.maplocalleader = ' '

key.map('n', '<S-l>', ':bnext<CR>', { desc = 'Go to next buffer' })
key.map('n', '<S-h>', ':bprevious<CR>', { desc = 'Go to previous buffer' })

key.map('n', '<leader>sv', ':vsplit<CR>', { desc = 'Split window vertically' })
key.map('n', '<leader>sh', ':split<CR>', { desc = 'Split window horizontally' })

key.map('n', 'n', 'nzzzv', { desc = 'Next search result (centered)' })
key.map('n', 'N', 'Nzzzv', { desc = 'Previous search result (centered)' })
key.map('n', '<C-d>', '<C-d>zz', { desc = 'Half page down (centered)' })
key.map('n', '<C-u>', '<C-u>zz', { desc = 'Half page up (centered)' })

key.map('x', '<leader>p', [["_dP]], { desc = 'Paste without yanking' })
key.map({ 'n', 'v' }, '<leader>d', [["_d]], { desc = 'Delete without yanking' })

key.map('n', '<A-j>', ':m .+1<CR>==', { desc = 'Move line down' })
key.map('n', '<A-k>', ':m .-2<CR>==', { desc = 'Move line up' })
key.map('v', '<A-j>', ":m '>+1<CR>gv=gv", { desc = 'Move selection down' })
key.map('v', '<A-k>', ":m '<-2<CR>gv=gv", { desc = 'Move selection up' })

key.map('v', '<', '<gv', { desc = 'Indent left and reselect' })
key.map('v', '>', '>gv', { desc = 'Indent right and reselect' })

key.map('n', 'J', 'mzJ`z', { desc = 'Join lines and keep cursor position' })

key.map('n', '<leader>x', '<cmd>!chmod +x %<CR>', { desc = 'Make the file executable' })

key.map('n', '<leader>mm', '<cmd>make<CR>', { desc = 'Run make in CWD' })

key.map('n', '<leader>s', [[:s/\<<C-r><C-w>\>//gI<Left><Left><Left>]], { desc = 'Replace all occurances of what is under cursor'})

key.map('n', 'j', function()
	return vim.v.count == 0 and 'gj' or 'j'
end, { expr = true, desc = 'Down (wrap-aware)' })
key.map('n', 'k', function()
	return vim.v.count == 0 and 'gk' or 'k'
end, { expr = true, desc = 'Up (wrap-aware)' })
