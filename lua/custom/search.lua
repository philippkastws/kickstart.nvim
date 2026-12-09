local builtin = require 'telescope.builtin'
local map = vim.keymap.set

map('n', '<leader>f', builtin.find_files, { desc = 'Find File' })
map('n', '<leader>F', function() builtin.find_files { hidden = true, no_ignore = true } end, { desc = 'Find File (including hidden and ignored)' })
map('n', '<leader>g', function() require('telescope').extensions.live_grep_args.live_grep_args() end, { desc = 'Grep Text' })
map('n', '<leader>G', function() builtin.live_grep { hidden = true, glob_pattern = '*' } end, { desc = 'Grep Text (including hidden)' })
map('n', '<leader>h', builtin.command_history, { desc = 'Command History' })
map('n', '<leader>.', builtin.resume, { desc = 'Telescope Resume' })
map('n', '<leader>o', builtin.oldfiles, { desc = 'Recent Files' })
map('n', '<leader>B', builtin.current_buffer_fuzzy_find, { desc = 'Buffer Fuzzy Find' })
map('n', '<leader>b', builtin.buffers, { desc = 'Show Buffers' })

-- Preserve the selected-text searches from the old configuration.
map('x', '<leader>g', 'y<Esc>:Telescope live_grep<CR><C-r>"', { desc = 'Grep Selected Text' })
map('x', '<leader>f', 'y<Esc>:Telescope find_files<CR><C-r>"', { desc = 'Find File from Selected Text' })

-- Keep the dropdown variant of current-buffer search. Double-<leader> belongs
-- to EasyMotion's default prefix; <leader>b already opens the buffer picker.
map(
  'n',
  '<leader>/',
  function()
    builtin.current_buffer_fuzzy_find(require('telescope.themes').get_dropdown {
      winblend = 10,
      previewer = false,
    })
  end,
  { desc = 'Fuzzily Search Current Buffer' }
)
