 Select a git repository from the $GIT_DIR directory using fzf
sgit() {
  local gitDir
  gitDir=$(fdfind --hidden --type d --glob ".git" --no-ignore-vcs "$USER_GIT_DIR" -x dirname | \
    fzf --prompt "Select a git directory (Alt+C Open in code): " \
        --bind "alt-c:execute(code {})+accept" \
        --preview 'eza -ah -1 --color=always --icons {}' \
        --height=50%) 
  
  echo "$gitDir"
}
# Change directory to a git repository selected with fzf from the $GIT_DIR directory
cgit() {
  selected_dir=$(sgit)

  # If a directory is selected, cd into it
  if [ -n "$selected_dir" ]; then
    cd "$selected_dir" || return 1
  else
    echo "No git directory selected."
  fi
}

openLazygit() {
  local gitdir
  if [[ -n "$1" ]] && git -C "$1" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    # Use the provided directory argument
    gitdir=$(git -C "$1" rev-parse --show-toplevel)
  elif [[ -z "$1" ]] && git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    # No argument and inside a git repo — use current repo
    gitdir=$(git rev-parse --show-toplevel)
  else
    # Fall back to interactive selection
    gitdir=$(sgit)
  fi

  # Check if the selected or provided directory is a valid git repository
  if [[ -n "$gitdir" ]] && git -C "$gitdir" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    local branch_before=$(git -C "$gitdir" rev-parse --abbrev-ref HEAD 2>/dev/null)
    lazygit -p "$gitdir"
    local branch_after=$(git -C "$gitdir" rev-parse --abbrev-ref HEAD 2>/dev/null)

    # Signal parent shell to refresh prompt if branch changed (when opened from tmux popup)
    if [[ -n "$PARENT_PID" && "$branch_before" != "$branch_after" ]]; then
      kill -USR1 "$PARENT_PID" 2>/dev/null
    fi
  else
    echo "No valid git directory selected."
  fi
}

# Git worktree manager wrapper - enables cd in current shell
wt() {
  local output
  output=$(worktree "$@")

  # Handle output: path for cd, or WORKTREE_CD: signal from remove
  if [[ "$output" == WORKTREE_CD:* ]]; then
    local target="${output#WORKTREE_CD:}"
    cd "$target"
  elif [[ -n "$output" && -d "$output" ]]; then
    cd "$output"
  fi
}


timezsh() {
  shell=${1-$SHELL}
  for i in $(seq 1 10); do /usr/bin/time "$shell" -i -c exit; done
}

mksh() {
  { echo '#!/usr/bin/env bash
'; xclip -selection clipboard -o; } > "$1" && chmod +x "$1" && bat "$1"
}