-- persistence.nvim: save the open files on exit, one session per folder and git branch.
-- It never restores by itself: press <leader>wr.
vim.pack.add { 'https://github.com/folke/persistence.nvim' }
require('persistence').setup {}

-- Tool windows cannot be restored from a session, so close them before it is saved.
vim.api.nvim_create_autocmd('User', {
  pattern = 'PersistenceSavePre',
  group = vim.api.nvim_create_augroup('custom-persistence', { clear = true }),
  callback = function()
    pcall(vim.cmd, 'DiffviewClose')
    pcall(vim.cmd, 'Neotree close')
  end,
})

require('which-key').add { { '<leader>w', group = '[W]ork session' } }
vim.keymap.set('n', '<leader>wr', function() require('persistence').load() end, { desc = '[W]ork session [R]estore for this folder' })
vim.keymap.set('n', '<leader>ws', function() require('persistence').select() end, { desc = '[W]ork session [S]elect' })
