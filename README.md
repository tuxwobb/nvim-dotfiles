# Neovim dotfiles

My personal Neovim configuration.

The environment supports Python, Bash, Lua, YAML, HTML, and Markdown. Everything simple and portable. It is very easy to extend another languages.

- No manual plugin setup
- No rebuilding configurations from scratch
- Lazy.nvim and Mason take care of installing the plugins, language servers, formatters, and other development tools automatically.

Just clone, stow, and code.

![neovim](https://github.com/tuxwobb/nvim-dotfiles/tree/main/images/neovim.png)

## Requirements

- Neovim >= 0.10
- git
- C compiler (for Treesitter parsers)
- ripgrep, fd (optional, for fuzzy finding)
- Nerd Font (optional, for icons)
- stow

## Installation

```sh
# Back up an existing config
mv ~/.config/nvim ~/.config/nvim.bak

# Clone repository
git clone https://github.com/tuxwobb/nvim-dotfiles.git && cd nvim-dotfiles && stow nvim

# Run neovim (plugins install on first launch)
nvim
```

## Configuration structure

```
.
├── init.lua          # Entry point
└── lua/
    ├── config/       # Options, keymaps, autocmds
    └── plugins/      # Plugin specs
```

## Plugins

- lazy.nvim for plugin management
- mason + LSP for language support
- blink.cmp for autocompletion
- treesitter for syntax highlighting
- telescope, Neo-tree & Oil for navigation
- conform.nvim for code formatting
- copilot and copilot-chat for AI-assisted coding
- couple of helpers for git, terminal, and other development tasks

## License

MIT
