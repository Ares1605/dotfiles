#!/bin/bash
cd ../wallpapers
path="$HOME/Pictures/wallpapers/"
mkdir -p "$path"
cp -f *.jpg *.png *.webp "$path" 2>/dev/null
