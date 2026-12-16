-----------------------------------------------------------
-- Keymaps
-----------------------------------------------------------

-- General keymaps
key = vim.keymap.set

-- Scroll half a page and keep the cursor line centered.
key('n', '<C-d>', '<C-d>zz', { desc = 'Scroll down and center' })
key('n', '<C-u>', '<C-u>zz', { desc = 'Scroll up and center' })

-- Create, delete, switch buffers
key('n', 'L', ':bnext<CR>')
key('n', 'H', ':bprevious<CR>')
key('n', '<C-w>x', ':bdelete<CR>')
key('n', '<C-w>c', ':enew<CR>')

-- Flash.nvim

-- Jump to any visible match: type a few characters, then press a label.
key({ 'n', 'x', 'o' }, 's', function()
    require('flash').jump()
end, { desc = 'Flash: jump' })

-- Jump by Treesitter node (functions, blocks, statements, ...).
key({ 'n', 'x', 'o' }, 'S', function()
    require('flash').treesitter()
end, { desc = 'Flash: Treesitter jump' })

-- Mini.files
key('n', '<C-w>e', function()
    require("mini.files").open()
end, { desc = 'Mini files' })
