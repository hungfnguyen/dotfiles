#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ZINIT_HOME="${XDG_DATA_HOME:-$HOME/.local/share}/zinit/zinit.git"

if ! command -v apt-get >/dev/null 2>&1; then
  echo "This installer expects Ubuntu/Debian with apt-get." >&2
  exit 1
fi

sudo apt-get update
sudo apt-get install -y \
  git \
  curl \
  zsh \
  stow \
  tmux \
  neovim \
  ripgrep \
  fd-find \
  fzf \
  jq \
  yq

mkdir -p "$HOME/.local/bin"
if command -v fdfind >/dev/null 2>&1 && [[ ! -e "$HOME/.local/bin/fd" ]]; then
  ln -s "$(command -v fdfind)" "$HOME/.local/bin/fd"
fi

if ! command -v zoxide >/dev/null 2>&1; then
  curl -sSfL https://raw.githubusercontent.com/ajeetdsouza/zoxide/main/install.sh | sh
fi

if [[ ! -d "$ZINIT_HOME" ]]; then
  mkdir -p "$(dirname "$ZINIT_HOME")"
  git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
else
  git -C "$ZINIT_HOME" pull --ff-only
fi

echo
echo "lazygit is not installed by this script because Ubuntu package availability varies."
echo "Install it from https://github.com/jesseduffield/lazygit when needed."
echo
echo "Next:"
echo "  cd $DOTFILES_DIR"
echo "  stow --target=\"\$HOME\" zsh tmux nvim git"
echo "  chsh -s \"$(command -v zsh)\""
