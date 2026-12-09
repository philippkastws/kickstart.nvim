local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add {
  gh 'nvim-treesitter/nvim-treesitter-context',
  { src = gh 'nvim-treesitter/nvim-treesitter-textobjects', version = 'main' },
}

require('treesitter-context').setup { max_lines = 10 }
vim.keymap.set('n', '<C-m>', function() require('treesitter-context').go_to_context(vim.v.count1) end, { silent = true, desc = 'Go to Treesitter Context' })

require('nvim-treesitter-textobjects').setup {
  select = {
    lookahead = true,
    selection_modes = {
      ['@parameter.outer'] = 'v',
      ['@function.outer'] = 'V',
    },
    include_surrounding_whitespace = false,
  },
}

local textobjects = {
  am = { '@function.outer', 'textobjects', 'Around Function' },
  im = { '@function.inner', 'textobjects', 'Inside Function' },
  af = { '@function.outer', 'textobjects', 'Around Function' },
  ['if'] = { '@function.inner', 'textobjects', 'Inside Function' },
  ac = { '@class.outer', 'textobjects', 'Around Class' },
  ic = { '@class.inner', 'textobjects', 'Inside Class' },
  as = { '@local.scope', 'locals', 'Around Scope' },
}
for keys, object in pairs(textobjects) do
  vim.keymap.set({ 'x', 'o' }, keys, function() require('nvim-treesitter-textobjects.select').select_textobject(object[1], object[2]) end, { desc = object[3] })
end
