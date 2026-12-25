#!/bin/bash
# Sets up this machine from the repo. Safe to run again: anything already in place is left alone.
#   ./setup.sh               install the tools, then link the config files
#   ./setup.sh --links-only  only link the config files
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
BACKUP="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)-$$"
CATPPUCCIN_COMMIT=6e40906b2de115edbc438cbb34e6b56274581ee6
links_only=0
case "${1:-}" in
    "") ;;
    --links-only) links_only=1 ;;
    *) echo "Usage: ./setup.sh [--links-only]" >&2; exit 2 ;;
esac

# Move an existing file or folder in $HOME to this run's dated backup folder.
backup() {
    local saved="$BACKUP/${1#"$HOME"/}"
    mkdir -p "$(dirname "$saved")"
    mv "$1" "$saved"
    echo "  saved the old one to $saved"
}

# link <file in the repo> <place in $HOME>
link() {
    local src="$REPO/$1" dst="$2"
    if [ ! -e "$src" ]; then
        echo "Skipping $1: not in the repo"
        return
    fi
    if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
        echo "Already linked: $dst"
        return
    fi
    echo "Linking $dst"
    mkdir -p "$(dirname "$dst")"
    if [ -e "$dst" ] || [ -L "$dst" ]; then backup "$dst"; fi
    ln -s "$src" "$dst"
}

# clone <url> <folder>: only if the folder isn't there yet
clone() {
    if [ -d "$2" ]; then
        echo "Already installed: $2"
    else
        echo "Installing $2"
        git clone --quiet --depth 1 "$1" "$2"
    fi
}

install_catppuccin() {
    # TPM keeps catppuccin/tmux in a folder called "tmux". Newer versions look different, so stay on one commit.
    local dir="$HOME/.tmux/plugins/tmux"
    if [ -d "$dir" ] && [ ! -e "$dir/.git" ]; then
        echo "Replacing a copy of Catppuccin that git can't manage"
        backup "$dir"
    fi
    [ -d "$dir" ] || git clone --quiet https://github.com/catppuccin/tmux "$dir"
    if [ "$(git -C "$dir" rev-parse HEAD)" = "$CATPPUCCIN_COMMIT" ]; then
        echo "Catppuccin is on the pinned version"
    elif [ -n "$(git -C "$dir" status --porcelain)" ]; then
        echo "Catppuccin has local changes, so it was left as it is: $dir" >&2
    else
        git -C "$dir" cat-file -e "$CATPPUCCIN_COMMIT^{commit}" 2>/dev/null ||
            git -C "$dir" fetch --quiet origin "$CATPPUCCIN_COMMIT"
        git -C "$dir" checkout --quiet --detach "$CATPPUCCIN_COMMIT"
        echo "Catppuccin set to the pinned version"
    fi
}

if [ "$links_only" = 0 ]; then
    if [ ! -f "$HOME/.vim/autoload/plug.vim" ]; then
        echo "Installing vim-plug"
        curl -fsSLo "$HOME/.vim/autoload/plug.vim" --create-dirs \
            https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
    fi

    # --no-update-rc: .zshrc already loads ~/.fzf.zsh, and it is a link into this repo
    clone https://github.com/junegunn/fzf.git "$HOME/.fzf"
    [ -f "$HOME/.fzf.zsh" ] || "$HOME/.fzf/install" --key-bindings --completion --no-update-rc

    if [ ! -d "$HOME/.oh-my-zsh" ]; then
        echo "Installing oh-my-zsh"
        installer="$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
        ZSH="$HOME/.oh-my-zsh" sh -c "$installer" "" --unattended --keep-zshrc
    fi
    ZSH_CUSTOM="$HOME/.oh-my-zsh/custom"
    clone https://github.com/romkatv/powerlevel10k.git "$ZSH_CUSTOM/themes/powerlevel10k"
    clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
    clone https://github.com/zsh-users/zsh-syntax-highlighting "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"
    clone https://github.com/agkozak/zsh-z "$ZSH_CUSTOM/plugins/z"

    clone https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
    install_catppuccin
fi

link .zshrc "$HOME/.zshrc"
link .vimrc "$HOME/.vimrc"
link .tmux.conf "$HOME/.tmux.conf"
link coc-settings.json "$HOME/.vim/coc-settings.json"
link .p10k.zsh "$HOME/.p10k.zsh"
if [ "$(uname)" = Darwin ]; then
    link ghostty/config.ghostty "$HOME/Library/Application Support/com.mitchellh.ghostty/config.ghostty"
fi

echo
echo "Setup completed!"
if [ -d "$BACKUP" ]; then echo "Your old files are in $BACKUP"; fi
echo "Don't forget to:"
echo "  1. Open vim and run :PlugInstall"
echo "  2. Open tmux and press prefix + I to fetch the other tmux plugins"
echo "  3. Restart your shell (or 'source ~/.zshrc') and run 'p10k configure' if ~/.p10k.zsh doesn't exist"
