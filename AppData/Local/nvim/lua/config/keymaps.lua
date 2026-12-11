-----------------------------------------------------------
-- Keymaps
-----------------------------------------------------------

-- General keymaps

-- Scroll half a page and keep the cursor line centered.
vim.keymap.set('n', '<C-d>', '<C-d>zz', { desc = 'Scroll down and center' })
vim.keymap.set('n', '<C-u>', '<C-u>zz', { desc = 'Scroll up and center' })

-- Flash.nvim

-- Jump to any visible match: type a few characters, then press a label.
vim.keymap.set({ 'n', 'x', 'o' }, 's', function()
    require('flash').jump()
end, { desc = 'Flash: jump' })

-- Jump by Treesitter node (functions, blocks, statements, ...).
vim.keymap.set({ 'n', 'x', 'o' }, 'S', function()
    require('flash').treesitter()
end, { desc = 'Flash: Treesitter jump' })

