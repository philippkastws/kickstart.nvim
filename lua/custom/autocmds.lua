local group = vim.api.nvim_create_augroup('custom-autocmds', { clear = true })

-- Spell-check Markdown and commit messages only while editing: undercurls
-- appear on InsertEnter and are cleared again on InsertLeave, so rendered prose
-- stays clean while reading. `<leader>So` still turns spell on permanently.
vim.api.nvim_create_autocmd('FileType', {
  group = group,
  pattern = { 'gitcommit', 'markdown' },
  callback = function()
    if vim.wo.spell then return end
    vim.b.custom_spell_insert_only = true
    vim.opt_local.spell = false
  end,
})

vim.api.nvim_create_autocmd('InsertEnter', {
  group = group,
  callback = function()
    if not vim.b.custom_spell_insert_only then return end
    vim.w.custom_spell_was_on = vim.wo.spell
    vim.opt_local.spell = true
  end,
})

vim.api.nvim_create_autocmd('InsertLeave', {
  group = group,
  callback = function()
    if not vim.b.custom_spell_insert_only then return end
    if vim.w.custom_spell_was_on ~= nil then vim.opt_local.spell = vim.w.custom_spell_was_on end
    vim.w.custom_spell_was_on = nil
  end,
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
