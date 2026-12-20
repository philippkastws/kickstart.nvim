local function gh(repo) return 'https://github.com/' .. repo end

vim.g.github_enterprise_urls = { 'https://git.autodesk.com' }

vim.pack.add {
  gh 'tpope/vim-fugitive',
  gh 'tpope/vim-rhubarb',
  gh 'sindrets/diffview.nvim',
  gh 'CoreyKaylor/diffbandit.nvim',
  gh 'kdheepak/lazygit.nvim',
}

-- Side-by-side diff viewer with connector gutters. Commands: :DiffBandit
-- (see :DiffBandit help); the optional native core is not installed, so it
-- runs on the pure-Lua fallback.
require('diffbandit').setup {}

require('diffview').setup {
  enhanced_diff_hl = false,
  hooks = {
    diff_buf_read = function()
      vim.opt_local.wrap = false
      vim.opt_local.list = false
      vim.opt_local.relativenumber = false
    end,
  },
}
