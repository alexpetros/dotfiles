#!/bin/bash
#
# Create symlinks from expeted dotfile locations to this repo
# This should only be run by the Makefile, from the repository root

# Variables
repo_dir=$(pwd)
ln_flags='-svn'
mkdir -p ~/.config/nvim
mkdir -p ~/.config/ghostty

# Crate symlinks (will fail if file exists)
ln $ln_flags $repo_dir/git/gitignore ~/.gitignore
ln $ln_flags $repo_dir/ghostty/config ~/.config/ghostty
ln $ln_flags $repo_dir/helix ~/.config
ln $ln_flags $repo_dir/latex/latexmkrc ~/.latexmkrc
ln $ln_flags $repo_dir/tmux/tmux.conf ~/.tmux.conf
ln $ln_flags $repo_dir/nvim/init.lua ~/.config/nvim/init.lua
ln $ln_flags $repo_dir/nvim/vimrc ~/.config/nvim/vimrc
ln $ln_flags $repo_dir/nvim/after ~/.config/nvim/after
ln $ln_flags $repo_dir/zsh/zshenv ~/.zshenv
ln $ln_flags $repo_dir/zsh/zshrc ~/.zshrc

# Create empty local zshrc if one doesn't exist
touch $HOME/.zshrc.local

# Install vim-plug
if [[ -f "$HOME/.vim/autoload/plug.vim" ]]; then
  echo "vim-plug already installed"
else
  curl -fLo $HOME/.vim/autoload/plug.vim --create-dirs \
    https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
fi

# Install tpm
if [[ -d "$HOME/.tmux/plugins/tpm" ]]; then
  echo "tmux plugin manager already installed"
else
  git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
fi

# Basic git settings
touch ~/.gitignore
git config --global core.excludesfile ~/.gitignore
git config --global core.pager 'less -x4'
git config --global pull.rebase true
git config --global advice.skippedCherryPicks false
git config --global diff.colorMoved zebra
git config --global init.defaultBranch main

echo 'make-symlinks executed succesfully'
exit 0
