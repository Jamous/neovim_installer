#!/bin/sh
cp -r ~/.config/nvim/ .
git add .
git commit -m 'automated update'
git push
