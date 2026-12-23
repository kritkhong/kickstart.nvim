-- diffview.nvim: review all changed files side by side.
--   Inside the view: <Tab> / <S-Tab> next / previous file, g? shows all keys.
vim.pack.add { 'https://github.com/sindrets/diffview.nvim' }
require('diffview').setup {}

require('which-key').add { { '<leader>g', group = '[G]it diff view' } }
vim.keymap.set('n', '<leader>gd', '<cmd>DiffviewOpen<CR>', { desc = '[G]it [D]iff of uncommitted changes' })
-- Three dots = changes since the branch left the default branch, the same diff a GitHub PR shows.
-- --imply-local puts the real file on the right side, so you can edit it and LSP works.
vim.keymap.set('n', '<leader>gp', '<cmd>DiffviewOpen origin/HEAD...HEAD --imply-local<CR>', { desc = '[G]it diff of branch, as in a [P]R' })
vim.keymap.set('n', '<leader>gh', '<cmd>DiffviewFileHistory %<CR>', { desc = '[G]it [H]istory of this file' })
vim.keymap.set('n', '<leader>gc', '<cmd>DiffviewClose<CR>', { desc = '[G]it diff view [C]lose' })
