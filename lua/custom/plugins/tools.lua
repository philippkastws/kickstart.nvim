local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add {
  gh 'RRethy/vim-illuminate',
  gh 'kevinhwang91/nvim-bqf',
  { src = gh 'akinsho/toggleterm.nvim', version = vim.version.range '2.*' },
  gh 'folke/trouble.nvim',
  gh 'chentoast/marks.nvim',
  gh 'vim-scripts/BufOnly.vim',
  gh 'rmagatti/auto-session',
  gh 'esmuellert/nvim-eslint',
}

require('illuminate').configure {
  providers = { 'lsp', 'treesitter', 'regex' },
}

require('mini.cursorword').setup {}
-- Newer Mini versions default to coloring line numbers. Preserve the old sign column.
require('mini.diff').setup { view = { style = 'sign' } }
local animate = require 'mini.animate'
animate.setup {
  cursor = { enable = false },
  scroll = { enable = false },
  open = { winblend = animate.gen_winblend.linear { from = 20, to = 40 } },
  close = { winblend = animate.gen_winblend.linear { from = 20, to = 40 } },
}

require('toggleterm').setup {
  open_mapping = [[<C-t>]],
  size = 30,
  on_open = function() vim.o.timeoutlen = 0 end,
  on_close = function() vim.o.timeoutlen = 1000 end,
}

require('trouble').setup {}

require('marks').setup {
  signs = true,
  sign_priority = {
    lower = 2,
    upper = 3,
    builtin = 1,
    bookmark = 4,
  },
  mappings = { delete_line = 'dm-' },
}
vim.api.nvim_set_hl(0, 'MarkSignNumHL', {})

-- Enable automatic session creation, saving, and restoration.
require('auto-session').setup { enabled = true }

-- nvim-eslint owns the ESLint client; do not also enable lspconfig's eslint server.
local nvim_eslint = require 'nvim-eslint'
local eslint_capabilities = vim.tbl_deep_extend('force', nvim_eslint.make_client_capabilities(), require('cmp_nvim_lsp').default_capabilities())
nvim_eslint.setup { capabilities = eslint_capabilities }
