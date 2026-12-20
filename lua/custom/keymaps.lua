local map = vim.keymap.set

-- Neovim 0.12 installs these globally. They would make the existing, direct
-- `gr` references mapping wait for another key, so use the personal LSP maps only.
for _, keys in ipairs { 'grn', 'grr', 'gri', 'grt', 'grx' } do
  pcall(vim.keymap.del, 'n', keys)
end
pcall(vim.keymap.del, { 'n', 'x' }, 'gra')

require('which-key').add {
  { '<leader>a', group = 'Actions and Selections' },
  { '<leader>d', group = 'Diff and Diagnostics' },
  { '<leader>k', group = 'LSP' },
  { '<leader>l', group = 'Buffers' },
  { '<leader>t', group = 'Telescope and Toggles' },
  { '<leader>S', group = 'Spell' },
  { '<leader>W', group = 'Whitespace and UI' },
}

-- General leader mappings.
map('n', '<leader>q', '<cmd>qall<CR>', { desc = 'Quit All' })
map('n', '<leader>i', '<cmd>Git<CR>', { desc = 'Git Fugitive' })
map({ 'n', 'x' }, '<leader>w', '<C-w>w', { desc = 'Next Window' })
map('n', '<leader>p', '<C-w>W', { desc = 'Previous Window' })
map('n', '<leader>c', '<cmd>bd<CR>', { desc = 'Close Buffer' })
map({ 'n', 'x' }, '<leader>r', '@:', { desc = 'Repeat Last Ex Command' })
map('n', '<leader>R', '<cmd>Ranger<CR>', { desc = 'Ranger' })
map('n', '<leader>z', '<cmd>Yazi<CR>', { desc = 'Yazi' })
map('n', '<leader>O', '<cmd>Yazi<CR>', { desc = 'Yazi' })
map('n', '<leader>e', function()
  local tree = require('nvim-tree.api').tree
  if tree.is_visible() then
    tree.close()
  else
    tree.toggle { find_file = true }
  end
end, { desc = 'Toggle NvimTree and Find Current File' })
map('n', '<leader>E', '<cmd>Explore<CR>', { desc = 'Explore' })
map('n', '<leader>x', function() require('gitsigns').nav_hunk 'next' end, { desc = 'Next Hunk' })
map('n', '<leader>y', function() require('gitsigns').nav_hunk 'prev' end, { desc = 'Previous Hunk' })
map('n', '<leader>X', function() require('gitsigns').reset_hunk() end, { desc = 'Reset Hunk' })
map('n', '<leader>L', '<cmd>LazyGit<CR>', { desc = 'LazyGit' })
map('n', '<leader>C', '<C-w>c', { desc = 'Close Window' })
map('n', '<leader>s', '<cmd>write<CR>', { desc = 'Write File' })
-- Keep the old `:` mapping: CmdlineLeave then also clears the message area.
map('n', '<leader>n', ':noh<CR>', { desc = 'Clear Search Highlight and Message' })
map('n', '<leader>m', '<C-w>o', { desc = 'Only Window' })
map('x', '<leader>b', "y'>p", { desc = 'Copy Selected Block Below' })
map('x', '<leader>d', ':DiffClipboard<CR>', { desc = 'Compare Selection with Clipboard' })

-- Telescope commands and tabs.
map('n', '<leader>ta', '<cmd>Telescope commands<CR>', { desc = 'All Commands' })
map('n', '<leader>tr', '<cmd>Telescope resume<CR>', { desc = 'Telescope Resume' })
map('n', '<leader>tp', '<C-p>', { desc = 'Previous Buffer Key (<C-p>)' })
map('n', '<leader>tn', '<cmd>tabNext<CR>', { desc = 'Next Tab' })

-- Selection and path helpers.
map('n', '<leader>am', 'vab', { desc = 'Select Outer Block' })
map('n', '<leader>at', 'vat', { desc = 'Select Outer Tag' })
map('n', '<leader>af', 'va{', { desc = 'Select Outer Curly Block' })
map('n', '<leader>ag', '<cmd>Gedit<CR>', { desc = 'Gedit' })
map('n', '<leader>ac', '<cmd>let @+=expand("%") . ":" . line(".")<CR>', { desc = 'Copy Relative Path and Line' })
map('x', '<leader>ac', [[:<C-u>let @+=expand('%') . ':' . line("'<") . '-' . line("'>")<CR>]], { desc = 'Copy Relative Path and Visual Range' })

-- Diff, diagnostics, and buffer management.
map('n', '<leader>di', '<cmd>Gitsigns preview_hunk_inline<CR>', { desc = 'Preview Hunk Inline' })
map('n', '<leader>dd', '<cmd>Gitsigns diffthis<CR>', { desc = 'Diff This' })
map('n', '<leader>dm', '<cmd>write !diff % -<CR>', { desc = 'Diff In-memory Changes' })
map('n', '<leader>db', '<cmd>BufOnly<CR>', { desc = 'Close All Other Buffers' })
map('n', '<leader>dn', function() MiniDiff.toggle_overlay() end, { desc = 'Mini Diff Overlay' })
map('n', '<leader>do', '<cmd>DiffviewOpen origin/HEAD...HEAD<CR>', { desc = 'Diff Against origin/HEAD' })
map('n', '<leader>dp', '<cmd>DiffviewOpen --ignore-space-change origin/HEAD...HEAD<CR>', { desc = 'Diff Against origin/HEAD (Ignore Space)' })
map('n', '<leader>dc', '<cmd>DiffviewClose<CR>', { desc = 'Close Diffview' })
map('n', '<leader>D', '<cmd>DiffviewOpen<CR>', { desc = 'Open Diffview' })
map('n', '<leader>dB', '<cmd>DiffBandit git<CR>', { desc = 'Open DiffBandit Git Changes' })
map('n', '<leader>tm', '<cmd>RenderMarkdown buf_toggle<CR>', { desc = 'Toggle Markdown Rendering' })
map('n', '<leader>lc', '<cmd>BufOnly<CR>', { desc = 'Close All Other Buffers' })
map('n', '<leader>lp', '<cmd>BufferLineCyclePrev<CR>', { desc = 'Previous Buffer' })
map('n', '<leader>ln', '<cmd>BufferLineCycleNext<CR>', { desc = 'Next Buffer' })

-- Spelling.
map('n', '<leader>So', function()
  vim.o.spell = true
  vim.opt_local.spell = true
  vim.b.custom_spell_insert_only = false
  vim.o.spelloptions = 'camel'
  vim.api.nvim_set_hl(0, 'SpellBad', { undercurl = true, bg = '#552222', ctermbg = 224, sp = '#c36969' })
end, { desc = 'Enable Spelling' })
map('n', '<leader>Sx', function()
  vim.o.spell = false
  vim.opt_local.spell = false
  vim.b.custom_spell_insert_only = false
end, { desc = 'Disable Spelling' })
map('n', '<leader>Ss', 'z=', { desc = 'Spelling Suggestions' })
map('n', '<leader>Sa', 'zg', { desc = 'Add Word to Dictionary' })

-- Whitespace and UI toggles.
map('n', '<leader>Ws', function()
  vim.opt.listchars = { space = '·', tab = '→ ', trail = '.', precedes = '«', extends = '»', eol = '¶' }
  vim.o.list = true
end, { desc = 'Show Whitespace' })
map('n', '<leader>Wh', '<cmd>set listchars& | set nolist<CR>', { desc = 'Hide Whitespace' })
map('n', '<leader>Wt', '<cmd>set showtabline=0<CR>', { desc = 'Hide Tabline' })
map('n', '<leader>Wz', '<cmd>set showtabline=2<CR>', { desc = 'Show Tabline' })
map('n', '<leader>Ww', '<cmd>set wrap!<CR>', { desc = 'Toggle Wrap' })
map('n', '<leader>Wb', '<cmd>Gitsigns toggle_current_line_blame<CR>', { desc = 'Toggle Current Line Blame' })

-- Conform falls back to LSP formatting and also supports visual ranges.
map({ 'n', 'x' }, '<leader>kf', function() require('conform').format { async = true } end, { desc = 'Format Buffer or Selection' })
map('n', 'gl', function()
  local virtual_text = vim.diagnostic.config().virtual_text
  local enabled = virtual_text == true or type(virtual_text) == 'table'
  vim.diagnostic.config { virtual_text = not enabled }
end, { desc = 'Toggle Diagnostic Virtual Text' })

-- AnyJump: toggle whether VCS ignore files are honored.
map('n', '<leader>J', function()
  local disabled = vim.g.any_jump_disable_vcs_ignore == 1 or vim.g.any_jump_disable_vcs_ignore == true
  vim.g.any_jump_disable_vcs_ignore = disabled and 0 or 1
  vim.notify(disabled and 'AnyJump: honoring VCS ignore files' or 'AnyJump: searching ignored files')
end, { desc = 'Toggle AnyJump VCS Ignore' })

-- Window movement, including moving the windows themselves.
map('n', '<C-h>', '<C-w><C-h>', { desc = 'Focus Left Window' })
map('n', '<C-j>', '<C-w><C-j>', { desc = 'Focus Lower Window' })
map('n', '<C-k>', '<C-w><C-k>', { desc = 'Focus Upper Window' })
map('n', '<C-l>', '<C-w><C-l>', { desc = 'Focus Right Window' })
map('n', '<C-S-h>', '<C-w>H', { desc = 'Move Window Left' })
map('n', '<C-S-j>', '<C-w>J', { desc = 'Move Window Down' })
map('n', '<C-S-k>', '<C-w>K', { desc = 'Move Window Up' })
map('n', '<C-S-l>', '<C-w>L', { desc = 'Move Window Right' })
map('n', 'q:', '<nop>')
map('n', 'q/', '<nop>')
map('n', 'q?', '<nop>')

-- Personal navigation and keyboard-layout mappings.
map('n', '<F10>', '<cmd>Inspect<CR>', { desc = 'Inspect Highlight Groups' })
map('n', '<A-j>', 'J', { desc = 'Join Lines' })
map('n', '<A-k>', 'K', { desc = 'Keyword Lookup' })
map('n', '<A-h>', 'H', { desc = 'Top of Screen' })
map('n', '<A-l>', 'L', { desc = 'Bottom of Screen' })
map({ 'n', 'x', 'o' }, 'J', '<C-d>', { remap = true, desc = 'Page Down' })
map({ 'n', 'x', 'o' }, 'K', '<C-u>', { remap = true, desc = 'Page Up' })
map('n', '<C-a>', 'ggVG', { desc = 'Select Entire Buffer' })
map('n', '<A-a>', 'ggVG', { desc = 'Select Entire Buffer' })
map('n', '<F3>', ']')
map('n', '<S-F3>', '[')
map('n', '5', '[')
map('n', '6', ']')
map('n', '<S-l>', '<cmd>bnext<CR>', { desc = 'Next Buffer' })
map('n', '<S-h>', '<cmd>bprevious<CR>', { desc = 'Previous Buffer' })

map('n', '<C-ö>', '<C-[')
map('n', '<C-ä>', '<C-]>')
map('n', '<C-¨>', '<C-]>')
map('n', '<C-ü>', '<C-[')
map('i', '<C-ö>', '<C-[')
map('i', '<C-ä>', '<C-]>')
map('i', '<C-ü>', '<C-[')
map('i', '<C-é>', '<C-]>')

-- EasyMotion mappings intentionally allow recursive <Plug> expansion.
map('x', '<leader>s', '<Plug>(easymotion-s)', { remap = true, desc = 'EasyMotion Search' })
map('n', '<leader><leader>s', '<Plug>(easymotion-overwin-f)', { remap = true, desc = 'EasyMotion Over Window' })
map('x', '<leader><leader>s', '<Plug>(easymotion-s)', { remap = true, desc = 'EasyMotion Search' })
map({ 'n', 'x' }, 's', '<Plug>(easymotion-s)', { remap = true, desc = 'EasyMotion Search' })

-- Keep deletions and changes out of the yank registers.
map('n', '<BS>', '"_X')
map('n', '<C-BS>', '"_x')
map({ 'n', 'x' }, 'd', '"_d')
map({ 'n', 'x' }, 'C', '"_C')
map({ 'n', 'x' }, 'c', '"_c')
map('n', 'x', '"_x')
map('n', 'X', '"_X')
map('x', 'p', 'P')
map('x', 'y', 'ygv<Esc>')

-- Insert-mode undo breakpoints and movement.
for _, key in ipairs { ',', '.', '(', '[', '=', '<Space>', '<CR>' } do
  map('i', key, key .. '<C-g>u')
end
map('i', '<C-u>', '<C-o>u')
map('i', '<C-h>', '<C-o>h')
map('i', '<C-j>', '<C-o>j')
map('i', '<C-k>', '<C-o>k')
map('i', '<C-l>', '<C-o>l')
map('i', '<Esc>', '<Esc>`^')
map('i', '<S-Down>', '<Down>')
map('i', '<S-Up>', '<Up>')
map('x', '/', [["fy/\V<C-R>f<CR>]], { desc = 'Search for Visual Selection' })

-- Copilot's <Plug> mappings must also be recursive.
map('i', '<C-.>', '<Plug>(copilot-next)', { remap = true, silent = true })
map('i', '<C-,>', '<Plug>(copilot-previous)', { remap = true, silent = true })
map('i', '<C-ä>', '<Plug>(copilot-next)', { remap = true, silent = true })
map('i', '<C-ö>', '<Plug>(copilot-previous)', { remap = true, silent = true })
