local function gh(repo) return 'https://github.com/' .. repo end

-- Keep the existing Copilot and nvim-cmp workflow, but configure it only once.
vim.g.copilot_enabled = true
vim.g.copilot_no_tab_map = true
vim.g.copilot_assume_mapped = true
vim.g.copilot_tab_fallback = ''

vim.pack.add {
  gh 'hrsh7th/nvim-cmp',
  gh 'hrsh7th/cmp-nvim-lsp',
  gh 'hrsh7th/cmp-buffer',
  gh 'hrsh7th/cmp-path',
  gh 'hrsh7th/cmp-cmdline',
  gh 'github/copilot.vim',
  { src = gh 'CopilotC-Nvim/CopilotChat.nvim', version = 'main' },
}

local cmp = require 'cmp'
cmp.setup {
  snippet = {
    expand = function(args) vim.snippet.expand(args.body) end,
  },
  view = {
    entries = { vertical_positioning = 'above' },
  },
  mapping = cmp.mapping.preset.insert {
    ['<C-b>'] = cmp.mapping.scroll_docs(-4),
    ['<C-f>'] = cmp.mapping.scroll_docs(4),
    ['<C-Space>'] = cmp.mapping.complete(),
    ['<C-e>'] = cmp.mapping.abort(),
    ['<CR>'] = cmp.mapping.confirm { select = true },
    ['<Right>'] = cmp.mapping.confirm { select = true },
    ['<Tab>'] = cmp.mapping(function(fallback)
      if vim.fn.exists '*copilot#Accept' == 1 then
        local copilot_keys = vim.fn['copilot#Accept']()
        if type(copilot_keys) == 'string' and copilot_keys ~= '' then
          vim.api.nvim_feedkeys(copilot_keys, 'i', true)
          return
        end
      end
      fallback()
    end, { 'i', 's' }),
  },
  sources = cmp.config.sources({
    { name = 'nvim_lsp' },
  }, {
    { name = 'buffer' },
  }),
}

cmp.setup.cmdline({ '/', '?' }, {
  mapping = cmp.mapping.preset.cmdline(),
  sources = { { name = 'buffer' } },
})

cmp.setup.cmdline(':', {
  mapping = cmp.mapping.preset.cmdline(),
  sources = cmp.config.sources({
    { name = 'path' },
  }, {
    { name = 'cmdline' },
  }),
  matching = { disallow_symbol_nonprefix_matching = false },
})

-- Share cmp's completion capabilities with every native LSP configuration.
vim.lsp.config('*', { capabilities = require('cmp_nvim_lsp').default_capabilities() })

require('CopilotChat').setup {}
