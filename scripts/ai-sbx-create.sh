#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$HOME/.dotfiles"

exec docker create --name ai_sbx -it \
    --volume "$HOME/projs/sbx:/root/projs" \
    --mount "type=bind,src=$DOTFILES_DIR/ai-sbx/gh-app.pem,dst=/run/secrets/gh-app.pem,readonly" \
    --mount "type=bind,src=$DOTFILES_DIR/ai-sbx/gh-app.json,dst=/run/secrets/gh-app.json,readonly" \
    ai_sbx bash
