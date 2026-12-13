#!/usr/bin/env bash
# Installs this Ghostty and Neovim setup on macOS.
# Existing configs are backed up first, never deleted.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
GHOSTTY_DIR="$HOME/.config/ghostty"
NVIM_DIR="$HOME/.config/nvim"
STAMP="$(date +%Y%m%d-%H%M%S)"

backup() {
  if [ -e "$1" ]; then
    mv "$1" "$1.bak-$STAMP"
    echo "Backed up $1 -> $1.bak-$STAMP"
  fi
}

# 1. Fonts (Homebrew is optional)
if command -v brew >/dev/null 2>&1; then
  brew install --cask font-courier-prime font-hack-nerd-font || true
else
  echo "Homebrew not found: install the fonts Courier Prime and Hack Nerd Font yourself."
fi

# 2. Ghostty config and themes
mkdir -p "$GHOSTTY_DIR/themes"
backup "$GHOSTTY_DIR/config.ghostty"
cp "$REPO_DIR/ghostty/config.ghostty" "$GHOSTTY_DIR/config.ghostty"
cp -R "$REPO_DIR/ghostty/themes/." "$GHOSTTY_DIR/themes/"

# 3. Cursor shaders (a separate repo, cloned rather than copied)
if [ ! -d "$GHOSTTY_DIR/shaders/.git" ]; then
  git clone --depth 1 https://github.com/sahaj-b/ghostty-cursor-shaders "$GHOSTTY_DIR/shaders"
fi

# 4. Neovim config
backup "$NVIM_DIR"
cp -R "$REPO_DIR/nvim" "$NVIM_DIR"

echo
echo "Done. Next steps:"
echo "  1. Quit Ghostty completely (Cmd+Q) and reopen it."
echo "  2. Run: nvim --headless \"+Lazy! sync\" +qa   (installs the Neovim plugins)"
echo "  3. Open nvim and check the theme loads."
