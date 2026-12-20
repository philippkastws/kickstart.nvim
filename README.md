# Nvim Mach 2 On Diet

A personal [kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim) configuration
for Neovim 0.12+, using native `vim.pack`, Telescope, modern LSP and Treesitter
APIs, Everforest, and a set of long-standing personal keybindings.

## Features

- **Navigation:** Telescope, live-grep-args, NvimTree, Yazi, Ranger, EasyMotion,
  AnyJump, and visual-multi.
- **Git:** Fugitive, Rhubarb, GitSigns, Diffview, DiffBandit, LazyGit, and MiniDiff.
- **Completion:** nvim-cmp, native Neovim snippets, Copilot, and CopilotChat.
- **Language support:** TypeScript, CSS, Lua, and ESLint through native LSP,
  Mason, nvim-lspconfig, and nvim-eslint.
- **Editing:** Conform formatting, Treesitter context and textobjects, Mini.ai,
  Mini.surround, and automatic indentation detection.
- **UI:** Everforest, Airline, Bufferline, Which-key, Trouble, Marks, and in-buffer Markdown rendering.
- **Sessions:** automatic session creation, saving, and restoration.

## Requirements

Required:

- Neovim 0.12 or newer
- Git, Make, unzip, and a C compiler
- [ripgrep](https://github.com/BurntSushi/ripgrep)
- [fd](https://github.com/sharkdp/fd)
- [Tree-sitter CLI](https://github.com/tree-sitter/tree-sitter)
- Node.js and npm for the TypeScript and CSS language servers

Optional tools used by mappings or plugins:

- `fzf`, `ranger`, `yazi`, and `lazygit`
- A Nerd Font selected in the terminal
- Copilot authentication through the usual `:Copilot setup` flow

## Installation

Clone the repository:

```sh
git clone https://github.com/philippkastws/kickstart.nvim.git \
  ~/.config/kickstart-new-hope.nvim
```

Start Neovim with this configuration:

```sh
NVIM_APPNAME=kickstart-new-hope.nvim nvim
```

An optional shell alias is:

```sh
alias nvim-kickstart='NVIM_APPNAME=kickstart-new-hope.nvim nvim'
```

The first startup installs plugins with `vim.pack`, installs configured Mason
tools, and downloads the Treesitter parsers. Run `:checkhealth` if anything is
missing.

To use this as the default configuration instead, clone it into
`~/.config/nvim` after backing up any existing configuration and omit
`NVIM_APPNAME`.

## Keybindings

The leader and local leader are both **Space**. Which-key displays the available
prefix groups. The main mappings are listed here; `lua/custom/keymaps.lua`,
`lua/custom/search.lua`, and `lua/custom/lsp.lua` are the authoritative sources.

### Search and files

| Key | Action |
| --- | --- |
| `<leader>f` | Find files |
| `<leader>F` | Find files, including hidden and ignored files |
| `<leader>g` | Live grep with editable arguments |
| `<leader>G` | Live grep, including hidden files |
| Visual `<leader>f` | Find files using the selected text |
| Visual `<leader>g` | Live grep using the selected text |
| `<leader>b` | Show buffers |
| `<leader>B` | Search the current buffer |
| `<leader>o` | Open recent files |
| `<leader>.` | Resume the previous Telescope picker |
| `<leader>/` | Dropdown search in the current buffer |
| `<leader>h` | Search command history |
| `<leader>ta` | List commands |
| `<leader>tr` | Resume Telescope |

### General

| Key | Action |
| --- | --- |
| `<leader>q` | Quit all |
| `<leader>s` | Write the current file |
| `<leader>n` | Clear search highlighting and the message area |
| `<leader>r` | Repeat the last Ex command |
| `<leader>R` | Open Ranger |
| `<leader>z` / `<leader>O` | Open Yazi |
| `<leader>e` | Toggle NvimTree and locate the current file |
| `<leader>E` | Open Netrw Explore |
| `<leader>w` / `<leader>p` | Next / previous window |
| `<leader>c` | Delete the current buffer |
| `<leader>C` | Close the current window |
| `<leader>m` | Make the current window the only window |
| `<S-h>` / `<S-l>` | Previous / next buffer |
| `<leader>lp` / `<leader>ln` | Previous / next Bufferline buffer |
| `<leader>lc` | Close all other buffers |

### Git and diffs

| Key | Action |
| --- | --- |
| `<leader>i` | Open Fugitive Git |
| `<leader>L` | Open LazyGit |
| `<leader>x` / `<leader>y` | Next / previous Git hunk |
| `<leader>X` | Reset the current hunk |
| `<leader>di` | Preview the current hunk inline |
| `<leader>dd` | Diff the current file against the index |
| `<leader>dm` | Diff in-memory changes |
| `<leader>dn` | Toggle the MiniDiff overlay |
| `<leader>do` | Diff against `origin/HEAD...HEAD` |
| `<leader>dp` | Diff against `origin/HEAD...HEAD`, ignoring space changes |
| `<leader>D` | Open Diffview |
| `<leader>dB` | Open DiffBandit Git changes |
| `<leader>dc` | Close Diffview |
| `<leader>db` | Close all other buffers |
| `<leader>Wb` | Toggle current-line Git blame |

### LSP and diagnostics

| Key | Action |
| --- | --- |
| `gd` | Definition |
| `gD` | Declaration |
| `gi` | Implementation |
| `go` | Type definition |
| `gr` | References |
| `gO` / `gW` | Document / workspace symbols |
| `<F2>` | Rename |
| `<F4>` | Code action |
| `<leader>k…` | Equivalent LSP actions and signature help |
| `<leader>kf` | Format the buffer or selection through Conform |
| `<leader>dq` | Open the diagnostic location list |
| `gl` | Toggle diagnostic virtual text |

Diagnostic undercurls are enabled for every severity. Inline virtual text is
disabled by default and can be toggled with `gl`.

### Motion, spelling, and UI

| Key | Action |
| --- | --- |
| `s` | EasyMotion search |
| `<leader><leader>s` | EasyMotion search across windows |
| `<leader><leader>` | EasyMotion prefix |
| `J` / `K` | Page down / page up |
| `<C-h/j/k/l>` | Focus a neighboring window |
| `<C-S-h/j/k/l>` | Move the current window |
| `<F1>` | Toggle Floaterm |
| `<C-t>` | Toggle Toggleterm |
| `<C-m>` | Go to the current Treesitter context |
| `<F10>` | Inspect highlight groups under the cursor |
| `<leader>tm` | Toggle rendered Markdown in the current buffer |
| `<leader>S…` | Spelling controls |
| `<leader>W…` | Whitespace, wrapping, tabline, and blame controls |

Markdown and commit-message buffers enable spell checking only while inserting
and clear it on `InsertLeave`, so rendered prose is free of undercurls while
reading. `<leader>So` / `<leader>Sx` still switch it on or off permanently for
the current window.

## Completion

- `<Tab>` accepts a Copilot suggestion when available.
- `<CR>` and `<Right>` confirm a completion.
- `<C-Space>` opens completion.
- `<C-e>` dismisses completion.
- `<C-b>` / `<C-f>` scroll completion documentation.

Snippets use Neovim's native snippet engine.

## Configuration Layout

```text
init.lua                         Kickstart core and built-in integrations
lua/custom/
├── init.lua                     Explicit personal-module loading
├── options.lua                  Editor options and keyboard preferences
├── keymaps.lua                  General mappings and Which-key groups
├── search.lua                   Telescope and selected-text searches
├── lsp.lua                      Buffer-local LSP mappings
├── completion.lua               nvim-cmp, snippets, and Copilot
├── commands.lua                 DiffClipboard and ClearRegisters
├── autocmds.lua                 Personal autocommands
└── plugins/
    ├── init.lua                 Ordered plugin-module loading
    ├── ui.lua                   Everforest, Airline, Bufferline, highlights, Markdown
    ├── navigation.lua           File managers, FZF, EasyMotion, terminals
    ├── git.lua                  Fugitive, Diffview, DiffBandit, and LazyGit
    ├── tools.lua                Sessions, MiniDiff, Trouble, Marks, ESLint
    └── treesitter.lua           Treesitter context and textobjects
spell/en.utf-8.add              Personal spelling additions
nvim-pack-lock.json             Locked plugin revisions
```

Useful custom commands:

- `:DiffClipboard` compares the buffer with the clipboard.
- A visual-range `:DiffClipboard` compares only the selected lines.
- `:ClearRegisters` clears common Vim registers.
- `:RgHidden` searches the contents of hidden and ignored files with Ripgrep and FZF.
- `:RgHiddenFiles` finds hidden and ignored files by name or path.

## Maintenance

Check Neovim and plugin health:

```vim
:checkhealth
```

Open Mason to inspect language tools:

```vim
:Mason
```

Inspect pending plugin updates:

```vim
:lua vim.pack.update(nil, { offline = true })
```

Fetch and review plugin updates:

```vim
:lua vim.pack.update()
```

If updates are available, `vim.pack` opens a review buffer instead of displaying
a yes/no prompt. Confirm or cancel from that buffer:

- **`:write`** applies the updates and writes the new revisions to
  `nvim-pack-lock.json`.
- **`:quit`** closes the buffer without applying the updates.

If no review buffer appears, the plugins are already up to date. Restart Neovim
and test the configuration before committing the lockfile changes.

## Upstream Development

This repository uses two remotes:

- `origin`: this personal repository
- `upstream`: [nvim-lua/kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim)

Fetch upstream kickstart changes with:

```sh
git fetch upstream
```

Review them before merging; personal keybindings and UI settings intentionally
override some upstream defaults.

## License

MIT. See [LICENSE.md](LICENSE.md).
