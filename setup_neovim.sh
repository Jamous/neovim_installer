#!/bin/bash
# Install neovim
set -e

mkdir -p ~/.local/bin
APPIMAGE="nvim-linux-x86_64.appimage"
OLD_APPIMAGE="nvim-linux-x86_64-old.appimage"
chmod 755 "$APPIMAGE" "$OLD_APPIMAGE"

#Check if the current version will run
if ./"$APPIMAGE" --version >/dev/null 2>&1; then
  echo 'Installing current version of noevim'
  VERSION="$APPIMAGE"
elif ./"$OLD_APPIMAGE" --version >/dev/null 2>&1; then
  echo 'Installing legacy version of noevim'
  VERSION="$OLD_APPIMAGE"
else
  echo 'System does not support appimages'
  exit 1
fi

#Copy nvim and config to system
cp $VERSION ~/.local/bin/nvim
cp -r nvim ~/.config/nvim

#Test install
echo 'Testing install'
if ~/.local/bin/nvim --version >/dev/null 2>&1; then
  echo 'Installed succesfully'
else
  echo 'Install failed'
  exit 1
fi

#Update plugins
echo 'Installing plugins'
~/.local/bin/nvim --headless "+Lazy! sync" +qa 
echo 'Plugins installed'

#Output commands and close
echo 'Neovim installed, add this line to your profile to add to path'
echo 'export PATH="$HOME/.local/bin:$PATH"'

