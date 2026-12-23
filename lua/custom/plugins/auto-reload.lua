-- Auto-reload files that another program (Claude, git) changed on disk.
-- Neovim only looks at the disk at certain moments, so we also ask it to look regularly.
-- A buffer with unsaved edits is never overwritten: Neovim warns you instead.
vim.o.autoread = true

local function check_disk()
  -- Normal mode only, so text never moves under you while you type or select.
  if vim.api.nvim_get_mode().mode == 'n' and vim.fn.getcmdwintype() == '' then vim.cmd 'silent! checktime' end
end

local group = vim.api.nvim_create_augroup('custom-auto-reload', { clear = true })
vim.api.nvim_create_autocmd({ 'FocusGained', 'BufEnter' }, { group = group, callback = check_disk })

-- Why a timer: with nvim and Claude in side-by-side windows, nvim gets no event while you only watch it.
vim.fn.timer_start(2000, check_disk, { ['repeat'] = -1 })
