typeset -U path cdpath fpath manpath
for profile in ${(z)NIX_PROFILES}; do
  fpath+=($profile/share/zsh/site-functions $profile/share/zsh/$ZSH_VERSION/functions $profile/share/zsh/vendor-completions)
done

export PATH="$HOME/go/bin:$PATH"

autoload -U compinit && compinit

source /run/current-system/sw/share/zsh-autosuggestions/zsh-autosuggestions.zsh
ZSH_AUTOSUGGEST_STRATEGY=(history)

HISTSIZE=5000
SAVEHIST=5000
HISTFILE="$HOME/.zsh_history"
[[ -d ${HISTFILE:h} ]] || mkdir -p "${HISTFILE:h}"

if [[ $options[zle] = on ]]; then
  source /run/current-system/sw/share/fzf/key-bindings.zsh
  source /run/current-system/sw/share/fzf/completion.zsh
fi

source /run/current-system/sw/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

setopt HIST_FCNTL_LOCK APPEND_HISTORY HIST_EXPIRE_DUPS_FIRST HIST_FIND_NO_DUPS \
  HIST_IGNORE_ALL_DUPS HIST_IGNORE_DUPS HIST_IGNORE_SPACE HIST_SAVE_NO_DUPS \
  SHARE_HISTORY NO_EXTENDED_HISTORY

source /run/current-system/sw/share/zsh-powerlevel10k/powerlevel10k.zsh-theme
typeset -g POWERLEVEL9K_DISABLE_CONFIGURATION_WIZARD=true
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word

eval "$(zoxide init zsh)"

alias ls='eza --long --color=always --icons=always'
alias la='eza --long --all --color=always --icons=always'
alias cat='bat --paging=never'
alias cd='z'
alias lg='lazygit'
alias TODO='rg -p TODO | bat'
alias inv='nvim $(fzf --preview="bat --color=always {}")'
alias spf='superfile'
alias '..'='cd ..'
alias k='kubectl'

function y() {
  local tmp="$(mktemp -t "yazi-cwd.XXXXX")"
  command yazi "$@" --cwd-file="$tmp"
  if cwd="$(<"$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
    builtin cd -- "$cwd"
  fi
  rm -f -- "$tmp"
}

function lg() {
  export LAZYGIT_NEW_DIR_FILE=~/.lazygit/newdir
  command lazygit "$@"
  if [ -f "$LAZYGIT_NEW_DIR_FILE" ]; then
    cd "$(cat "$LAZYGIT_NEW_DIR_FILE")"
    rm -f "$LAZYGIT_NEW_DIR_FILE" > /dev/null
  fi
}

# Kitty shell integration
if test -n "$KITTY_INSTALLATION_DIR"; then
  export KITTY_SHELL_INTEGRATION="no-rc"
  autoload -Uz -- "$KITTY_INSTALLATION_DIR"/shell-integration/zsh/kitty-integration
  kitty-integration
  unfunction kitty-integration
fi

# WSL tweaks
if grep -qi microsoft /proc/version 2>/dev/null; then
  ulimit -n 65536
  alias docker=/run/current-system/sw/bin/docker
  alias powershell=/mnt/c/Windows/System32/WindowsPowerShell/v1.0/powershell.exe
  export JAVA_HOME="$(dirname "$(dirname "$(readlink -f "$(command -v java)")")")"
fi
