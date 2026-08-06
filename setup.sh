# Install vim-plug
curl -fLo ~/.vim/autoload/plug.vim --create-dirs \
    https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim

# Install fzf
git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf
~/.fzf/install

echo "Installing oh_my_zsh..."
sh -c "$(curl -fsSL https://raw.githubusercontent.com/robbyrussell/oh-my-zsh/master/tools/install.sh)"

ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

echo "Installing Powerlevel10k..."
[ -d "$ZSH_CUSTOM/themes/powerlevel10k" ] || \
    git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$ZSH_CUSTOM/themes/powerlevel10k"

echo "Installing zsh-autosuggestions..."
[ -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ] || \
    git clone --depth 1 https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions"

echo "Installing zsh-syntax-highlighting..."
[ -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ] || \
    git clone --depth 1 https://github.com/zsh-users/zsh-syntax-highlighting "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"

echo "Installing z..."
[ -d "$ZSH_CUSTOM/plugins/z" ] || \
    git clone --depth 1 https://github.com/agkozak/zsh-z "$ZSH_CUSTOM/plugins/z"

echo "Installing TPM (tmux plugin manager)..."
[ -d ~/.tmux/plugins/tpm ] || \
    git clone --depth 1 https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm

echo "Copying zshrc"
cp .zshrc ~/.zshrc

echo "Copying vimrc"
cp .vimrc ~/.vimrc

echo "Copying tmuxconf"
cp .tmux.conf ~/.tmux.conf

echo "Copying coc-settings.json"
mkdir -p ~/.vim
cp coc-settings.json ~/.vim/coc-settings.json

echo "Setup completed!"
echo "Don't forget to:"
echo "  1. Open vim and run :PlugInstall"
echo "  2. Open tmux and press prefix + I to fetch tmux plugins"
echo "  3. Restart your shell (or 'source ~/.zshrc') and run 'p10k configure' if ~/.p10k.zsh doesn't exist"
