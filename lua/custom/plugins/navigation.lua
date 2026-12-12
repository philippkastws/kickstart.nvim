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
  -- Rank matches in the content (the fourth field) instead of the filename.
  -- The initial query is needed because Ripgrep has already filtered the input;
  -- without it FZF would only display Ripgrep's traversal order.
  local fzf_options = { '--nth=4..' }
  if opts.args ~= '' then table.insert(fzf_options, '--query=' .. vim.fn.shellescape(opts.args)) end
  vim.fn['fzf#vim#grep'](command, 1, { options = fzf_options }, opts.bang and 1 or 0)
end, { bang = true, nargs = '*', desc = 'Search contents of hidden and ignored files with Ripgrep and FZF' })

vim.api.nvim_create_user_command(
  'RgHiddenFiles',
  function(opts)
    require('telescope.builtin').find_files {
      hidden = true,
      no_ignore = true,
      default_text = opts.args ~= '' and opts.args or nil,
      prompt_title = 'RgHiddenFiles',
    }
  end,
  { nargs = '*', desc = 'Find hidden and ignored files by name or path' }
)
