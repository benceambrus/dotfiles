-----------------------------------------------------------
-- flash.nvim: jump to visible text with search labels
-----------------------------------------------------------

vim.pack.add({
    { src = 'https://github.com/folke/flash.nvim' },
})

require('flash').setup({
    modes = { search = { enabled = true } },
})
