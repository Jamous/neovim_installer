#!/bin/sh
rm -f *.csv
git add .
git commit -m 'automated update'
git push
