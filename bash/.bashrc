#
# ~/.bashrc
#

# --- Bash basics ---
# interactive guard
[[ $- != *i* ]] && return

# completion
[[ -r /usr/share/bash-completion/bash_completion ]] && \
  . /usr/share/bash-completion/bash_completion

# colors
export CLICOLOR=1
export LS_COLORS="${LS_COLORS:-}"  # allow dircolors if you set it later

# safer defaults for interactive use
shopt -s checkwinsize autocd globstar extglob cdspell
shopt -s histappend cmdhist               # better history
HISTSIZE=50000
HISTFILESIZE=100000
HISTCONTROL=ignoredups:erasedups
HISTIGNORE="ls:bg:fg:history:exit:clear"
export HISTTIMEFORMAT='%F %T  '

# paging
export LESS='-R --use-color -Dd+r$Du+b -M'
export LESSOPEN='|lesspipe %s'

# --- Prompt (git-aware, fast) ---
# Minimal PS1 with git branch; requires git
__git_ps1() { git rev-parse --is-inside-work-tree &>/dev/null || return; 
  b=$(git symbolic-ref --short -q HEAD || git rev-parse --short HEAD); 
  [[ -n $b ]] && printf ' (%s)' "$b"; }
PS1='\[\e[38;5;110m\]\u@\h\[\e[0m\] \[\e[1;38;5;39m\]\w\[\e[0m\]\[\e[38;5;245m\]$(__git_ps1)\[\e[0m\] \$ '

# --- Better coreutils (readable defaults) ---
alias ls='eza --group-directories-first --icons=auto'
alias ll='eza -l --git --group-directories-first --icons=auto'
alias la='eza -la --git --icons=auto'
alias cat='bat --style=plain --paging=never'
alias grep='rg'
alias find='fd'
alias du1='du -hd1 | sort -h'
alias dfh='df -hT'
alias ..='cd ..'; alias ...='cd ../..'
alias v='vim'
alias cl='clear'

# --- fzf: fuzzy everything ---
# keybindings + completion
[[ -f /usr/share/fzf/key-bindings.bash ]] && . /usr/share/fzf/key-bindings.bash
[[ -f /usr/share/fzf/completion.bash   ]] && . /usr/share/fzf/completion.bash

# Ctrl-r: better history preview (requires bat)
export FZF_DEFAULT_OPTS='--height=40% --layout=reverse --border'
export FZF_CTRL_R_OPTS='--preview "echo {}"'

# default search tools
export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"

# --- zoxide: jump to dirs by frequency ---
eval "$(zoxide init bash)"
alias j='z'

# --- git QoL ---
alias gst='git status -sb'
alias gco='git checkout'
alias gcb='git checkout -b'
alias ga='git add -A'
alias gc='git commit -m'
alias gd='git diff'
alias gl='git log --oneline --graph --decorate -n 20'

# --- python/venv hint in prompt (if active) ---
venv_ps1() { [[ -n "$VIRTUAL_ENV" ]] && printf ' \e[38;5;178m[%s]\e[0m' "$(basename "$VIRTUAL_ENV")"; }
PROMPT_COMMAND='PS1="\[\e[38;5;110m\]\u@\h\[\e[0m\] \[\e[1;38;5;39m\]\w\[\e[0m\]\[\e[38;5;245m\]$(__git_ps1)\[\e[0m\]$(venv_ps1) \$ "; '"$PROMPT_COMMAND"

# --- direnv: per-project envs (great for ML/compilers) ---
eval "$(direnv hook bash)"

# --- small lifesavers ---
alias please='sudo $(fc -ln -1)'
alias :q='exit'
bind -x '"\C-g": "git status -sb 2>/dev/null | head -n 30"'

# fix Ctrl-S/Ctrl-Q flow control traps on some ttys
stty -ixon 2>/dev/null || true

