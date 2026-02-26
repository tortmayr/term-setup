#eza/ls aliases
alias tree="eza --tree"
alias ls='eza --icons'
alias lsa='ls -lah'
alias l='ls -lah'
alias ll='ls -lh'
alias la='ls -lAh'


#fzf overrides 
export FZF_DEFAULT_COMMAND='fdfind --type f --strip-cwd-prefix'
# fzf overrides
export FZF_CTRL_T_OPTS="
  --walker-skip .git,node_modules,target
  --preview 'if [ -d {} ]; then eza -ah -1 --color=always --icons {}; else bat -n --color=always --style=numbers {} 2>/dev/null || file -b {}; fi'
  --bind 'ctrl-/:change-preview-window(down|hidden|)'"

  USER_GIT_DIR

# Misc
export EDITOR="code"
export USER_GIT_DIR="$HOME/Git"
