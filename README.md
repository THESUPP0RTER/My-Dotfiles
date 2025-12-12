# dotfiles

My personal configuration files for macOS development environment.

## 🛠️ What's Included

### Shell
- **Zsh** - Shell configuration with Oh My Zsh
- **Powerlevel10k** - Fast and customizable prompt theme

### Terminal & Tools
- **[WezTerm](https://wezfurlong.org/wezterm/)** - GPU-accelerated terminal emulator
- **[Yazi](https://yazi-rs.github.io/)** - Blazing fast terminal file manager

### Window Management
- **[AeroSpace](https://github.com/nikitabobko/AeroSpace)** - Tiling window manager for macOS

### Status Bar
- **[SketchyBar](https://github.com/FelixKratz/SketchyBar)** - Custom macOS menu bar

### Editor
- **[Neovim](https://neovim.io/)** - Hyperextensible Vim-based text editor
  - Built on [kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim)
  - Configured for React/TypeScript development
  - LSP: `ts_ls`, `eslint`, `lua_ls`
  - Formatter: Prettier (via `prettierd`)
  - Autocompletion: blink.cmp
  - Fuzzy finder: Telescope
  - Syntax highlighting: Treesitter
  - Auto-pairing and JSX tag closing

## 📦 Installation

### Prerequisites
- macOS
- [Homebrew](https://brew.sh/)
- Git

### Clone the repository
```bash
git clone https://github.com/YOUR_USERNAME/dotfiles.git ~/dotfiles
```

### Install dependencies

```bash
# Install Oh My Zsh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# Install Powerlevel10k theme
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k

# Install tools via Homebrew
brew install neovim wezterm yazi sketchybar nikitabobko/tap/aerospace

# Install Node.js (for LSP servers)
brew install node pnpm
```

### Symlink configurations

```bash
# Backup existing configs if needed
mv ~/.zshrc ~/.zshrc.backup 2>/dev/null
mv ~/.config ~/.config.backup 2>/dev/null

# Create symlinks
ln -sf ~/dotfiles/.zshrc ~/.zshrc
ln -sf ~/dotfiles/.config ~/.config

# Reload shell
source ~/.zshrc
```

### Neovim setup

```bash
# Open Neovim - plugins will auto-install
nvim

# Inside Neovim, install LSP servers and formatters
:Mason
```

The following will be auto-installed:
- `ts_ls` - TypeScript/JavaScript LSP
- `eslint` - ESLint LSP
- `lua_ls` - Lua LSP
- `prettierd` - Prettier formatter (daemon)
- `eslint_d` - ESLint daemon
- `stylua` - Lua formatter

## 🎨 Customization

### Neovim
Configuration is in `.config/nvim/init.lua`. Key areas:
- **Line 94**: Enable/disable Nerd Font icons
- **Line 105**: Toggle relative line numbers
- **Line 676-707**: Add/remove LSP servers
- **Line 777-790**: Configure formatters
- **Line 979-996**: Add Treesitter parsers

### Keybinds (Neovim)
- Leader key: `<Space>`
- `<Space>sf` - Search files
- `<Space>sg` - Search by grep
- `<Space>cc` - Toggle comment
- `grd` - Go to definition
- `grr` - Go to references
- `K` - Hover documentation
- See `.config/nvim/init.lua` for full list

## 🖥️ Screenshots

_Coming soon_

## 📝 Notes

- **Nerd Font required**: Install a [Nerd Font](https://www.nerdfonts.com/) for proper icon display
- **macOS specific**: Some tools (AeroSpace, SketchyBar) only work on macOS
- Based on minimal configurations - easy to understand and modify

## 📚 Resources

- [Neovim Documentation](https://neovim.io/doc/)
- [kickstart.nvim Guide](https://github.com/nvim-lua/kickstart.nvim)
- [Oh My Zsh](https://ohmyz.sh/)
- [Awesome Neovim](https://github.com/rockerBOO/awesome-neovim)

## 📄 License

MIT
