# Created by newuser for 5.9

########## Environment Variables ##########

### XDG Base Directory 
export XDG_CONFIG_HOME=$HOME/.config
export XDG_CACHE_HOME=$HOME/.cache
export XDG_DATA_HOME=$HOME/.share
export XDG_STATE_HOME=$HOME/.state
export XDG_CURRENT_DESKTOP=sway
export XDG_SESSION_TYPE=wayland

### Applications Environment Variables
export SQLITE_HISTORY=$XDG_STATE_HOME/sqlite_history
export PYTHON_HISTORY=$XDG_STATE_HOME/python_history
export RUSTUP_HOME=$XDG_DATA_HOME/rustup
export CARGO_HOME=$XDG_DATA_HOME/cargo
export ZDOTDIR=$XDG_CONFIG_HOME/zsh
export HISTFILE=$XDG_STATE_HOME/zsh/history
export HISTSIZE=10000
export SAVEHIST=5000
export STARSHIP_CONFIG=$XDG_CONFIG_HOME/starship/starship.toml
export STARSHIP_CACHE=$XDG_CACHE_HOME/starship
export MANPAGER="sh -c 'col -bx | bat -l man -p'"
export MANROFFOPT="-c"
export NSS_DEFAULT_DB_DIR=$XDG_DATA_HOME/pki/nssdb

### Default Applications
export EDITOR=helix
export WM='sway'

### Path
export PATH=$PATH:$CARGO_HOME/bin
