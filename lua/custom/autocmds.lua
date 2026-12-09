local group = vim.api.nvim_create_augroup('custom-autocmds', { clear = true })

vim.api.nvim_create_autocmd('FileType', {
  group = group,
  pattern = { 'gitcommit', 'markdown' },
  callback = function() vim.opt_local.spell = true end,
})

vim.api.nvim_create_autocmd({ 'FocusGained', 'TermClose', 'TermLeave' }, {
  group = group,
  callback = function()
    if vim.o.buftype ~= 'nofile' then vim.cmd 'checktime' end
  end,
})

vim.api.nvim_create_autocmd('CursorHoldI', {
  group = group,
  callback = function() vim.o.undolevels = vim.o.undolevels end,
})

vim.api.nvim_create_autocmd('CmdlineLeave', {
  group = group,
  pattern = ':',
  callback = function() vim.api.nvim_echo({ { '', 'Normal' } }, false, {}) end,
})
