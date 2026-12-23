-- nvim-treesitter-context: keep the current class / method visible at the top while you scroll.
vim.pack.add { 'https://github.com/nvim-treesitter/nvim-treesitter-context' }
require('treesitter-context').setup {
  max_lines = 4, -- Cap the height, so deeply nested XML views do not fill the window
}
vim.keymap.set('n', '<leader>tc', '<cmd>TSContext toggle<CR>', { desc = '[T]oggle sticky [c]ontext' })
