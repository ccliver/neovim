#!/usr/bin/env bash
set -euo pipefail

repo="$(cd "$(dirname "$0")" && pwd)"

for pkg in neovim ripgrep git; do
  command -v "${pkg/neovim/nvim}" >/dev/null || brew install "$pkg"
done
brew list --cask font-jetbrains-mono-nerd-font >/dev/null 2>&1 || brew install --cask font-jetbrains-mono-nerd-font

link() {
  local src="$1" dest="$2"
  if [ -e "$dest" ] && [ ! -L "$dest" ]; then
    mv "$dest" "$dest.bak.$(date +%s)"
  fi
  ln -sfn "$src" "$dest"
}

mkdir -p ~/.config
link "$repo/nvim" ~/.config/nvim
link "$repo/vimrc" ~/.vimrc

nvim --headless "+Lazy! sync" +qa

echo "Done. Set your terminal font to JetBrainsMono Nerd Font."
