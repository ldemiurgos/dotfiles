## Aliases
alias ls='lsd'
alias cat='bat'
alias tree='ls --tree --depth 3'
alias py='python'
alias hx='helix'
alias gs='git status'
alias get-token='echo $GIT_TOKEN | wl-copy'
alias fetch='pfetch'

## Funtions to fix interaction with terminal emulators
function osc7-pwd() {
    emulate -L zsh # also sets localoptions for us
    setopt extendedglob
    local LC_ALL=C
    printf '\e]7;file://%s%s\e\' $HOST ${PWD//(#m)([^@-Za-z&-;_~])/%${(l:2::0:)$(([##16]#MATCH))}}
}

function chpwd-osc7-pwd() {
    (( ZSH_SUBSHELL )) || osc7-pwd
}

## Setup hooks
autoload -Uz add-zsh-hook compinit
add-zsh-hook -Uz chpwd chpwd-osc7-pwd

## Setup cache
zstyle ':completion:*' cache-path "$XDG_CACHE_HOME"/zsh/zcompcache 
compinit -d "$XDG_CACHE_HOME"/zsh/zcompdump-$ZSH_VERSION 


## Execute sway at login
if [ -z "${WAYLAND_DISPLAY}" ] && [ "${XDG_VTNR}" -eq 1 ]; then
  exec sway
fi

## Remove annoying files 
if [ -d ~/.pki ]; then
    rm -r ~/.pki
fi

## Load plugins
source $ZDOTDIR/plugins/plugins.zsh

## Start starship
eval "$(starship init zsh)"
