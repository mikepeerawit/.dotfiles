# .dotfiles

Welcome to my personal collection of dotfiles. As a macOS user, I've curated various configuration files to streamline and enhance my development workflow. My explorations into Linux have been broad, dabbling with distributions such as Ubuntu, Pop!\_OS, Elementary OS, and Linux Mint, each contributing to my understanding and preferences in setting up my environment.

This repository houses my configurations for:

Vim: Managed with vim-plug, using coc.nvim for completion/diagnostics and format-on-save via Prettier, NERDCommenter, fzf, vim-fugitive, and an airline statusline with the Catppuccin Mocha theme.  
Zsh: oh-my-zsh with the Powerlevel10k theme, fzf/zsh-syntax-highlighting/zsh-autosuggestions/z plugins, pnpm, nvm, and a 1Password CLI plugin integration.  
Tmux: Managed with TPM, including tmux-sensible, vim-tmux-navigator, and Catppuccin Mocha theming, plus clipboard/mouse passthrough tuned for working inside Claude Code.  
Coc: Conquer of Completion settings for a rich coding experience in Vim.  
Setup Script: A convenient script to automate the setup of these tools on a new machine.

Feel free to use and adapt these configurations to fit your own development needs. Enjoy crafting your ideal environment!

## Contents

| File | Purpose |
| --- | --- |
| `.zshrc` | Zsh / oh-my-zsh configuration |
| `.vimrc` | Vim configuration (vim-plug, coc.nvim, airline) |
| `.tmux.conf` | Tmux configuration (TPM, Catppuccin) |
| `coc-settings.json` | coc.nvim settings |
| `setup.sh` | Bootstrap script for a new machine |

## Prerequisites

`setup.sh` installs vim-plug, fzf, and oh-my-zsh, but a few dependencies it assumes are already in place or need to be grabbed separately:

- [Homebrew](https://brew.sh)
- [Powerlevel10k](https://github.com/romkatv/powerlevel10k) (`ZSH_THEME` in `.zshrc`) and a [Nerd Font](https://www.nerdfonts.com) for the prompt/airline icons
- oh-my-zsh custom plugins referenced in `.zshrc`: [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions), [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting), [z](https://github.com/agkozak/zsh-z)
- [nvm](https://github.com/nvm-sh/nvm) and [pnpm](https://pnpm.io) for Node
- [1Password CLI](https://developer.1password.com/docs/cli) (`~/.config/op/plugins.sh` is sourced in `.zshrc`)
- [TPM](https://github.com/tmux-plugins/tpm) for tmux plugins

## Usage

```sh
git clone git@github.com:mikepeerawit/.dotfiles.git
cd .dotfiles
./setup.sh
```

After the script finishes:

1. Open vim and run `:PlugInstall` to fetch the vim plugins.
2. Copy `coc-settings.json` to `~/.vim/coc-settings.json` (or your project's `.vim/coc-settings.json`) — it isn't copied automatically.
3. Install TPM, then open tmux and press `prefix + I` to fetch the tmux plugins.
4. Restart your shell (or `source ~/.zshrc`) to pick up the Powerlevel10k prompt; run `p10k configure` if `~/.p10k.zsh` doesn't already exist.
