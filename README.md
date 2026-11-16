# nvim-config

A modular Neovim configuration based on
[kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim), reorganized into
a multi-file structure and extended with additional plugins.

Leader key is `<Space>` - press it and wait for which-key.nvim to list
available bindings.

## Structure

```text
├── init.lua              # Entry point - loads core config and bootstraps lazy.nvim
├── lua/
│   ├── core/
│   │   ├── options.lua   # Editor options (vim.opt settings)
│   │   ├── keymaps.lua   # Global keybindings
│   │   ├── autocmds.lua  # Autocommands
│   │   └── theme.lua     # Follows the `theme` script, adds :Theme
│   ├── plugins/
│   │   ├── debug/        # Debug Adapter Protocol setup
│   │   ├── editor/       # Editor enhancements
│   │   ├── formatting/   # Formatting & linting
│   │   ├── git/          # Git integration
│   │   ├── lsp/          # Language server & completion
│   │   ├── testing/      # Test runners
│   │   └── treesitter/   # Syntax highlighting & text objects
│   └── themes/           # Colorschemes
```

Each plugin has its own file for easy customization and maintenance.

## Plugins

### Editor

- **telescope.nvim** - Fuzzy finder
- **oil.nvim** - File explorer
- **nvim-tree.lua** - File explorer sidebar
- **harpoon** - Quick file navigation
- **which-key.nvim** - Keybinding hints
- **mini.nvim** - Collection of small utilities
- **overseer.nvim** - Task runner
- **todo-comments.nvim** - Highlight TODO comments
- **nvim-autopairs** - Auto-close brackets
- **guess-indent.nvim** - Auto-detect indentation
- **indent-blankline.nvim** - Indent guides
- **markdown-preview.nvim** - Live-preview Markdown in the browser

### Formatting

- **conform.nvim** - Formatting
- **nvim-lint** - Linting

### Git

- **gitsigns.nvim** - Git signs in gutter
- **diffview.nvim** - Git diff viewer
- **git-conflict.nvim** - Conflict resolution

### LSP

- **nvim-lspconfig** - LSP configuration
- **blink.cmp** - Completion
- **lazydev.nvim** - Neovim Lua development
- **tailwind-tools.nvim** - Tailwind CSS class previews and sorting
- **mason.nvim** - Auto-installs LSP servers, formatters, and linters on
  first launch

### Debugging

- **nvim-dap** - Debug Adapter Protocol client
- **nvim-dap-ui** - Debugger UI (breakpoints, variables, stacks)
- **nvim-dap-virtual-text** - Inline variable values while stepping
- **nvim-dap-go** - Go debugging via Delve
- **nvim-dap-python** - Python debugging via debugpy
- **vscode-js-debug** - JavaScript/TypeScript debugging (`js-debug-adapter`, wired up manually in `dap.lua`)

### Testing

- **neotest** - Test runner (pytest, Go, Vitest, Jest), with `<leader>td` to debug the nearest test via DAP

### Treesitter

- **nvim-treesitter** - Syntax highlighting
- **treesitter-context** - Sticky context
- **treesitter-textobjects** - Enhanced text objects

### Themes

- rose-pine
- tokyonight
- gruvbox
- nord

The `theme` script in [dotfiles](https://github.com/davidmks/dotfiles) picks the theme for Ghostty, tmux and Neovim together. Every open Neovim switches when it runs. `:Theme` opens a picker that runs the same script. Without the script, Neovim falls back to rose-pine.

## Installation

### Requirements

- Neovim >= 0.9.0 (stable or nightly)
- git
- A C compiler (gcc)
- [ripgrep](https://github.com/BurntSushi/ripgrep)
- [fd](https://github.com/sharkdp/fd)
- A [Nerd Font](https://www.nerdfonts.com/) (optional, but recommended)

### Install

Back up your existing config if you have one:

```sh
mv ~/.config/nvim ~/.config/nvim.bak
mv ~/.local/share/nvim ~/.local/share/nvim.bak
```

Clone this repository:

```sh
git clone https://github.com/davidmks/nvim-config.git ~/.config/nvim
```

Start Neovim:

```sh
nvim
```

Lazy.nvim will automatically install all plugins on first launch.

## Customization

- **Add a plugin**: Create a new `.lua` file in the appropriate
  `lua/plugins/` subdirectory
- **Change keymaps**: Edit `lua/core/keymaps.lua`
- **Change options**: Edit `lua/core/options.lua`
- **Switch theme**: Run `:Theme`, or `theme <name>` in the shell
- **Change theme options**: Edit files in `lua/themes/`

## Credits

Based on [kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim)
by the Neovim community.

## License

[MIT](LICENSE.md)
