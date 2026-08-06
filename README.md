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

`setup.sh` installs vim-plug, fzf, oh-my-zsh, Powerlevel10k, the zsh-autosuggestions/zsh-syntax-highlighting/z plugins, and TPM, but a couple of things it doesn't cover:

- [Homebrew](https://brew.sh)
- A [Nerd Font](https://www.nerdfonts.com), for the Powerlevel10k prompt and airline icons to render correctly
- [nvm](https://github.com/nvm-sh/nvm) and [pnpm](https://pnpm.io) for Node
- [1Password CLI](https://developer.1password.com/docs/cli) (`~/.config/op/plugins.sh` is sourced in `.zshrc`)

## Usage

```sh
git clone git@github.com:mikepeerawit/.dotfiles.git
cd .dotfiles
./setup.sh
```

After the script finishes:

1. Open vim and run `:PlugInstall` to fetch the vim plugins.
2. Open tmux and press `prefix + I` to fetch the tmux plugins via TPM.
3. Restart your shell (or `source ~/.zshrc`) to pick up the Powerlevel10k prompt; run `p10k configure` if `~/.p10k.zsh` doesn't already exist.
