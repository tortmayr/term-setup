# Setup

## ZSH
- custom setup (stripped down version of oh-my-zsh)

Totally fine to start out with oh-my-zsh

Plugins that I use:

- zsh-completions (should be included in oh-my-zsh by default)
- zsh-syntax-highlighting
- zsh-autosuggestions


## TMUX config
See documented .tmux.conf


## Useful packages/binaries (some of them indirectly used in my script)
Installed via brew
- fzf
- tmux
- eza
- lazygit
- lazdocker

Installed via apt:

- jq
- fd-find
- bat

## fzf

### Set up fzf key bindings and fuzzy completion
Add to .zshrc:

```bash
source <(fzf --zsh)
```