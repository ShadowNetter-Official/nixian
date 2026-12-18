# environment variables
export EDITOR=vim.tiny

# prompt
PS1="\u@\h - \w > "

# path
export PATH="$PATH:/$HOME/.nix-profile/bin"
export PATH="$PATH:/nix/var/nix/profiles/default/bin"
export PATH="$PATH:$HOME/bin"
export PATH="$PATH:$HOME/.cargo/bin"

# alias
alias config="$EDITOR $HOME/.bashrc"
alias reload="source $HOME/.bashrc"
alias mv="mv -i"
alias ls="ls --color=always"
alias edit="$EDITOR"
