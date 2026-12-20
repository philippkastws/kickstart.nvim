local function gh(repo) return 'https://github.com/' .. repo end

vim.g.airline_theme = 'base16_ashes'

vim.pack.add {
  gh 'nvim-tree/nvim-web-devicons',
  gh 'ryanoasis/vim-devicons',
  gh 'vim-airline/vim-airline',
  gh 'vim-airline/vim-airline-themes',
  { src = gh 'akinsho/bufferline.nvim', version = 'main' },
  gh 'philippkastws/everforest-nvim',
  gh 'MeanderingProgrammer/render-markdown.nvim',
}

require('everforest').setup {
  colours_override = function(palette) palette.red = '#C36969' end,
}
vim.cmd.colorscheme 'everforest'

vim.g.airline_section_z = vim.fn['airline#section#create'] { 'Col %v L %l/%L' }

local bufferline = require 'bufferline'
local fg = '#222222'
local bg = '#555555'
local special = '#222222'
local fill_fg = '#555555'
local fill_bg = '#222222'
local selected_fg = '#222222'
local selected_bg = '#aaaaaa'
local indicator_fg = '#5c6a72'

local normal = { fg = fg, bg = bg }
local visible = { fg = fg, bg = bg }
local selected = { fg = selected_fg, bg = selected_bg, bold = true }
local highlights = {
  fill = { fg = fill_fg, bg = fill_bg },
  background = normal,
  buffer_visible = visible,
  buffer_selected = selected,
  tab = normal,
  tab_selected = selected,
  -- Tab separators still occupy a cell on each side of every tab, but fg matched
  -- to bg hides the bar glyphs, so tabs read as blocks separated by a coloured
  -- strip in the fill colour instead of vertical lines.
  tab_separator = { fg = fill_bg, bg = fill_bg },
  tab_separator_selected = { fg = fill_bg, bg = fill_bg },
  indicator_visible = visible,
  indicator_selected = { fg = indicator_fg, bg = selected_bg },
  close_button_visible = visible,
  close_button_selected = selected,
  modified = { fg = '#996666', bg = bg },
  modified_visible = { fg = '#996666', bg = bg },
  modified_selected = { fg = '#aa5555', bg = selected_bg },
  offset_separator = normal,
  trunc_marker = normal,
}

-- Generate the repeated bufferline states without the old configuration's
-- hundreds of nearly identical lines (and its undefined `bgcolor` variable).
for _, group in ipairs { 'close_button', 'numbers', 'diagnostic', 'hint', 'info', 'warning', 'error', 'separator', 'pick', 'duplicate' } do
  highlights[group] = vim.tbl_extend('force', {}, normal)
  highlights[group .. '_visible'] = vim.tbl_extend('force', {}, visible)
  highlights[group .. '_selected'] = vim.tbl_extend('force', {}, selected)
end
for _, group in ipairs { 'hint', 'info', 'warning', 'error' } do
  highlights[group].sp = special
  highlights[group .. '_selected'].sp = special
  highlights[group .. '_diagnostic'] = vim.tbl_extend('force', {}, normal, { sp = special })
  highlights[group .. '_diagnostic_visible'] = vim.tbl_extend('force', {}, visible)
  highlights[group .. '_diagnostic_selected'] = vim.tbl_extend('force', {}, selected, { sp = special })
end

bufferline.setup {
  highlights = highlights,
  options = {
    style_preset = bufferline.style_preset.no_italic,
    color_icons = true,
    diagnostics = 'nvim_lsp',
    separator_style = '',
    indicator = {
      icon = '❯',
      style = 'icon',
    },
    custom_filter = function(buf_number)
      local bufname = vim.fn.bufname(buf_number)
      return not (bufname:match '^fugitive://.*%.git//$' or vim.bo[buf_number].buftype == 'quickfix')
    end,
    offsets = {
      {
        filetype = 'NvimTree',
        text = 'File Explorer',
        text_align = 'left',
        separator = true,
      },
    },
  },
}

local function apply_highlights()
  local links = {
    TSKeyword = 'Purple',
    TSKeywordFunction = 'Purple',
    TSKeywordReturn = 'Purple',
    typescriptEndColons = 'Blue',
    ['@lsp.type.function.typescript'] = 'Blue',
    ['@lsp.typemod.function.readonly.typescript'] = 'Blue',
    ['@lsp.type.function.typescriptreact'] = 'Blue',
    ['@lsp.typemod.function.readonly.typescriptreact'] = 'Blue',
  }
  for group, target in pairs(links) do
    vim.api.nvim_set_hl(0, group, { link = target })
  end

  -- Use Everforest's palette directly so Git signs do not depend on link order.
  local sign_colors = {
    GitSignsAdd = '#a7c080',
    GitSignsUntracked = '#a7c080',
    GitSignsChange = '#7fbbb3',
    GitSignsChangedelete = '#7fbbb3',
    GitSignsDelete = '#c36969',
    GitSignsTopdelete = '#c36969',
    MiniDiffSignAdd = '#a7c080',
    MiniDiffSignChange = '#7fbbb3',
    MiniDiffSignDelete = '#c36969',
  }
  for group, color in pairs(sign_colors) do
    vim.api.nvim_set_hl(0, group, { fg = color })
  end

  vim.api.nvim_set_hl(0, 'markdownH1', { fg = 'LightBlue', bold = true })
  vim.api.nvim_set_hl(0, '@markup.heading.1.markdown', { fg = 'LightBlue', bold = true })
  vim.api.nvim_set_hl(0, '@string.special.path.gitignore', { fg = '#88996e' })
  vim.api.nvim_set_hl(0, 'DiagnosticUnderlineError', { fg = 'NONE', ctermfg = 'NONE', undercurl = true, cterm = { undercurl = true }, sp = '#f85552' })
  vim.api.nvim_set_hl(0, 'DiagnosticUnderlineWarn', { fg = 'NONE', ctermfg = 'NONE', undercurl = true, cterm = { undercurl = true }, sp = '#ff9e64' })
  vim.api.nvim_set_hl(0, 'DiagnosticUnderlineInfo', { fg = 'NONE', ctermfg = 'NONE', undercurl = true, cterm = { undercurl = true }, sp = '#7fbbb3' })
  vim.api.nvim_set_hl(0, 'DiagnosticUnderlineHint', { fg = 'NONE', ctermfg = 'NONE', undercurl = true, cterm = { undercurl = true }, sp = '#d699b6' })
  vim.api.nvim_set_hl(0, 'DiffText', { fg = 'NONE', bg = '#6a818f' })
  vim.api.nvim_set_hl(0, 'SpellBad', { undercurl = true, bg = '#552222', ctermbg = 224, sp = '#c36969' })
  vim.api.nvim_set_hl(0, 'CursorLine', { ctermbg = 11, bg = '#222222' })
  vim.api.nvim_set_hl(0, 'CursorLineNr', { ctermfg = 11, fg = 'Yellow' })
  vim.api.nvim_set_hl(0, 'Visual', { ctermbg = 11, bg = '#5B670F' })
  vim.api.nvim_set_hl(0, 'MarkSignNumHL', {})
  -- Apply directly so a theme ColorScheme event cannot restore the green default.
  vim.api.nvim_set_hl(0, 'BufferLineIndicatorSelected', { fg = indicator_fg, bg = selected_bg })

  for _, group in ipairs { 'Normal', 'NormalNC', 'NormalFloat' } do
    vim.api.nvim_set_hl(0, group, { ctermfg = 223, ctermbg = 235, fg = '#d3c6aa', bg = 'NONE' })
  end
end

vim.api.nvim_create_autocmd('ColorScheme', {
  group = vim.api.nvim_create_augroup('custom-highlights', { clear = true }),
  callback = apply_highlights,
})
apply_highlights()

-- Render Markdown in-buffer (headings, code blocks, tables, checkboxes, ...).
-- Toggle per buffer with <leader>tm; see :RenderMarkdown help.
require('render-markdown').setup {}
