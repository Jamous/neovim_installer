#!/bin/bash
# Install neovim
mkdir -p ~/.local/bin
APPIMAGE="nvim-linux-x86_64.appimage"
chmod 755 "$APPIMAGE"

#Check if fuse is present, if so put appimage in path, otherwise extract appimage to path.
if "$APPIMAGE" --version >/dev/null 2>&1; then
  cp "$APPIMAGE" ~/.local/bin/nvim 
  echo 'Neovim installed, add this line to your profile to add to path'
  echo 'export PATH="$HOME/.local/bin:$PATH"'
else
  ./"$APPIMAGE" --appimage-extract
  mv squashfs-root neovim-appimage
  cp -r neovim-appimage ~/.local/bin
  chmod 755 ~/.local/bin/neovim-appimage/usr/bin/nvim
  echo 'Neovim installed, add this line to your profile to add to path'
  echo 'export PATH="$HOME/.local/bin/neovim-appimage/usr/bin:$PATH"'
fi

#Copy nvim config to correct location
mkdir -p ~/.config/nvim
cp -r nvim ~/.config/nvim
