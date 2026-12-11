local function gh(repo) return 'https://github.com/' .. repo end

-- These globals must be set before their Vimscript plugins load.
vim.g.EasyMotion_do_shade = 0
vim.g.VM_theme = 'neon'
vim.g.any_jump_disable_vcs_ignore = 0
vim.g.ranger_replace_netrw = 0
vim.g.ranger_map_keys = 0
vim.g.bclose_no_plugin_maps = true

vim.g.floaterm_keymap_toggle = '<F1>'
vim.g.floaterm_autoinsert = 1
vim.g.floaterm_width = 0.9
vim.g.floaterm_height = 0.9
vim.g.floaterm_wintitle = 0
vim.g.floaterm_autoclose = 1

vim.pack.add {
  gh 'tpope/vim-commentary',
  gh 'easymotion/vim-easymotion',
  gh 'psliwka/vim-smoothie',
  gh 'junegunn/fzf',
  gh 'junegunn/fzf.vim',
  gh 'voldikss/vim-floaterm',
  gh 'francoiscabrol/ranger.vim',
  gh 'rbgrouleff/bclose.vim',
  gh 'pechorin/any-jump.vim',
  { src = gh 'mg979/vim-visual-multi', version = 'master' },
  gh 'nvim-tree/nvim-tree.lua',
  gh 'mikavilpas/yazi.nvim',
}

require('nvim-tree').setup {
  renderer = {
    icons = {
      glyphs = {
        git = { unstaged = vim.fn.nr2char(0xF14B) },
      },
    },
  },
}

require('yazi').setup {}

vim.api.nvim_create_user_command('RgHidden', function(opts)
  local command = 'rg --column --line-number --hidden --smart-case --no-heading --no-ignore --color=always ' .. vim.fn.shellescape(opts.args)
  vim.fn['fzf#vim#grep'](command, 1, opts.bang and 1 or 0)
end, { bang = true, nargs = '*', desc = 'Search hidden and ignored files with Ripgrep and FZF' })
