#!/bin/bash

if command -v nvim &>/dev/null; then
  echo "Neovim is already installed."
  exit 0
fi

# Use the official prebuilt release, see https://github.com/neovim/neovim/releases.
NEOVIM_VERSION="${NEOVIM_VERSION:-stable}"
INSTALL_DIR="$HOME/.local/opt"

case "$(uname -m)" in
  x86_64) ARCHIVE="nvim-linux-x86_64" ;;
  aarch64 | arm64) ARCHIVE="nvim-linux-arm64" ;;
  *)
    echo "Unsupported architecture: $(uname -m)"
    exit 1
    ;;
esac

mkdir -p "$INSTALL_DIR" "$HOME/.local/bin"
curl -fL "https://github.com/neovim/neovim/releases/download/${NEOVIM_VERSION}/${ARCHIVE}.tar.gz" | tar -xz -C "$INSTALL_DIR"
ln -sf "$INSTALL_DIR/$ARCHIVE/bin/nvim" "$HOME/.local/bin/nvim"
echo "Installed $("$HOME/.local/bin/nvim" --version | head -1). Make sure ~/.local/bin is in PATH."
