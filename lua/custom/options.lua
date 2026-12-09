-- Personal preferences carried over from the previous configuration.
vim.g.have_nerd_font = true

vim.o.number = true
vim.o.relativenumber = false
vim.o.mouse = 'a'
vim.o.showmode = false
vim.o.termguicolors = true
vim.o.undofile = true
vim.o.scrolloff = 5
vim.o.timeoutlen = 1000

vim.o.tabstop = 2
vim.o.shiftwidth = 2
vim.o.backspace = 'indent,eol,start'

vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.inccommand = 'split'

vim.o.list = true
vim.opt.listchars = {
  space = '·',
  tab = '→ ',
  trail = '.',
  precedes = '«',
  extends = '»',
  eol = '¶',
}

vim.o.cursorline = true
vim.o.signcolumn = 'yes'
vim.o.splitright = true
vim.o.splitbelow = true
vim.o.confirm = true

vim.o.spell = false
vim.o.spelllang = 'en_us'
vim.o.spelloptions = 'camel'
vim.o.spellcapcheck = ''

vim.opt.diffopt:append { 'filler', 'indent-heuristic', 'algorithm:histogram', 'inline:char', 'linematch:60' }
vim.opt.diffopt:remove 'iwhite'
vim.o.langmap = 'öäéà;[]{}'

-- Keep filetype indent scripts out of the way of Treesitter indentation.
vim.cmd 'filetype indent off'
vim.o.smartindent = false

-- This is a private Neovim API, so keep the experimental UI optional.
local ok, ui2 = pcall(require, 'vim._core.ui2')
if ok then
  ui2.enable {
    enable = true,
    msg = {
      targets = 'cmd',
      dialog = { height = 0.5 },
      msg = { height = 0.5 },
      pager = { height = 0.999 },
    },
  }
end
