lazy_load() {
    local cmd="$1"
    local init_cmd="$2"
    
    eval "$cmd() {
        unfunction $cmd
        eval \"$init_cmd\"
        $cmd \"\$@\"
    }"
}

if [[ $IS_MAC -ne 1 ]]; then
 source /home/ares/.cache/wal/colors.sh

 export COPY=/usr/bin/wl-copy

 lazy_load brew 'eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"'
else # Is MacOS
 export COPY=/usr/bin/pbcopy

 lazy_load brew 'eval "$(/opt/homebrew/bin/brew shellenv)"'
fi

export DOTFILES_DIR=$DOTFILES_PATH

# ===== Zsh Vi Mode Plugin =====
if [[ $IS_MAC -ne 1 ]]; then
 source $DOTFILES_DIR/.zsh/plugins/zsh-vi-mode/zsh-vi-mode.plugin.zsh
fi

alias ls='ls --color=auto'
alias grep='grep --color=auto'

alias t="toggl"
alias n="nvim"
alias v="vim"
alias gs="git status"
alias gl="git pull"
alias gd="git diff"
alias gp="git push"
alias gpu='git push -u origin $(git rev-parse --abbrev-ref HEAD | tr -d "\n")'
alias gc="git commit"
alias ga="git add"
alias gb="git branch"
alias gbc="git rev-parse --abbrev-ref HEAD | tr -d '\n' | $COPY"
alias gch="git checkout"
alias cfn="aws cloudformation"
alias tfm="terraform"
alias asl="aws sso login"
# TUI utility for git checkout when you forget the branch
#   More information: https://til.jakelazaroff.com/fzf/make-a-tui-for-switching-and-deleting-git-branches/
alias gcht="git branch | fzf --preview 'git log -p main..{-1} --color=always {-1}' --height ~100% | cut -c 3- | xargs git checkout"
alias venv="source .venv/bin/activate"
alias szc="source $HOME/.zshrc"
alias sv="source .venv/bin/activate"
alias nf="neofetch"
alias hr="hyprctl reload"
alias h="Hyprland"
alias fn="cd ~/Documents/notes/ && nvim ./ && cd -"
alias day="$DOTFILES_DIR/scripts/open-day-notes.sh"
export hc="$HOME/.config/hypr"
alias ls="eza"
alias df="duf"
alias tree="tre"
alias ssh="kitten ssh"
alias light-colors="kitty @ set-colors -a \
    foreground=#3760bf \
    background=#d5d6db \
    color0=#e9e9ed \
    color1=#f52a65 \
    color2=#587539 \
    color3=#8c6c3e \
    color4=#2e7de9 \
    color5=#9854f1 \
    color6=#007197 \
    color7=#6172b0 \
    color8=#a1a6c5 \
    color9=#f52a65 \
    color10=#587539 \
    color11=#8c6c3e \
    color12=#2e7de9 \
    color13=#9854f1 \
    color14=#007197 \
    color15=#3760bf"
alias reset-colors="kitty @ set-colors -a \
    foreground=#c1caf5 \
    background=#1a1b26 \
    color0=#15161e \
    color1=#f7768e \
    color2=#9ece6a \
    color3=#e0af68 \
    color4=#7aa2f7 \
    color5=#bb9af7 \
    color6=#7dcfff \
    color7=#a9b1d6 \
    color8=#414868 \
    color9=#f7768e \
    color10=#9ece6a \
    color11=#e0af68 \
    color12=#7aa2f7 \
    color13=#bb9af7 \
    color14=#7dcfff \
    color15=#c0caf5"

alias aib="docker build --build-arg HOST_UID=\$(id -u) --build-arg HOST_GID=\$(id -g) -t ai_sbx '$DOTFILES_DIR/ai-sbx/.'"
alias aic='"$DOTFILES_DIR/scripts/ai-sbx-create.sh"'
alias air="docker rm ai_sbx"
alias aiu="docker start -ai ai_sbx"
alias aid="docker stop ai_sbx"

alias oc="opencode"
alias ask="opencode --agent ask --model openai/openai/gpt-5.4"
alias awsc="eval \$(\"$DOTFILES_DIR/scripts/choose-aws-profile.sh\")"

alias i="sudo pacman -S"
alias is="pacman -Ss"

alias c=$COPY
alias cat="bat"
alias ocat="/usr/bin/cat"

alias bios="systemctl reboot --firmware-setup"
alias cheat="$DOTFILES_DIR/cheatsheet/viewer.sh"
alias cheat-add="$DOTFILES_DIR/cheatsheet/adder.sh"
alias md="$DOTFILES_DIR/scripts/render-md.sh"

export c="$HOME/.config"
export nc="$HOME/.config/nvim"
export kc="$HOME/.config/kitty"
export zc="$HOME/.zshrc"
export dc=$DOTFILES_DIR

# A less option my mycli, to disable line wrapping
#  More information: https://www.mycli.net/pager (Look at "Page Behavior" section)
export LESS="-SRXF"

# add github agent
eval "$(ssh-agent -s)" > /dev/null; ssh-add ~/.ssh/github_key 2>/dev/null

if [[ $DISABLE_STARSHIP != "true" ]]; then
    [[ -z "$STARSHIP_SHELL" ]] && eval "$(starship init zsh)"
fi

export PATH=$PATH:$HOME/.spicetify

export NVM_DIR="$HOME/.nvm"
# Add an explicit node version and add the --no-use flag to skip
# a long operation (should reduce NVM sourcing from .4s to 0.07s).
#
#  More info: https://www.ioannispoulakas.com/2020/02/22/how-to-speed-up-shell-load-while-using-nvm/
export PATH="$PATH:$HOME/.nvm/versions/node/v24.10.0/bin"
lazy_load nvm 'source /usr/share/nvm/init-nvm.sh --no-use'

export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - zsh)"

export PATH="$PATH:$HOME/.local/share/coursier/bin"

# adding gem to path for ruby
lazy_load gem 'export GEM_HOME="$(ruby -e '\''puts Gem.user_dir'\'')"; export PATH="$PATH:$GEM_HOME/bin"'

# ===== Dependency Tracking =====
# Sync all dependencies
alias sync-all="$DOTFILES_DIR/setup-scripts/sync-installed.sh"
# Or sync individually
alias sync-npm="$DOTFILES_DIR/setup-scripts/sync-npm.sh"
alias sync-pip="$DOTFILES_DIR/setup-scripts/sync-pip.sh"
alias sync-go="$DOTFILES_DIR/setup-scripts/sync-go.sh"
# ===============================

alias yay='env PATH=/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin yay'

# ===== Zsh Vi Mode Configuration =====
# Change cursor shape for different vi modes
ZVM_CURSOR_STYLE_ENABLED=true

export EDITOR='vim'

# Hook function to fix fzf key bindings after zsh-vi-mode loads
function zvm_after_init() {
  # Restore fzf key bindings (Ctrl+R for history search)
  [ -f /usr/share/fzf/key-bindings.zsh ] && source /usr/share/fzf/key-bindings.zsh
}
# =====================================
