hm_session_vars="/etc/profiles/per-user/$USER/etc/profile.d/hm-session-vars.sh"
if [[ -z "${HM_SESSION_VARS_SOURCED:-}" && -r "${hm_session_vars}" ]]; then
  source "${hm_session_vars}"
  export HM_SESSION_VARS_SOURCED=1
fi
unset hm_session_vars

typeset -U path cdpath fpath manpath

for profile in ${(z)NIX_PROFILES}; do
  fpath+=(
    "$profile/share/zsh/site-functions"
    "$profile/share/zsh/$ZSH_VERSION/functions"
    "$profile/share/zsh/vendor-completions"
  )
  manpath+=("$profile/share/man")
done

if [[ -z "${HELPDIR:-}" ]]; then
  for profile in ${(z)NIX_PROFILES}; do
    if [[ -d "$profile/share/zsh/$ZSH_VERSION/help" ]]; then
      HELPDIR="$profile/share/zsh/$ZSH_VERSION/help"
      break
    fi
  done
fi

autoload -U compinit && compinit

if command -v zoxide >/dev/null 2>&1; then
  eval "$(zoxide init zsh)"
fi

HISTSIZE="10000"
SAVEHIST="10000"
HISTFILE="${HOME}/.zsh_history"
mkdir -p "$(dirname "$HISTFILE")"

if [[ $options[zle] = on ]] && command -v fzf >/dev/null 2>&1; then
  source <(fzf --zsh)
fi

set_opts=(
  HIST_FCNTL_LOCK HIST_IGNORE_DUPS HIST_IGNORE_SPACE SHARE_HISTORY
  NO_APPEND_HISTORY NO_EXTENDED_HISTORY NO_HIST_EXPIRE_DUPS_FIRST
  NO_HIST_FIND_NO_DUPS NO_HIST_IGNORE_ALL_DUPS NO_HIST_SAVE_NO_DUPS
)
for opt in "${set_opts[@]}"; do
  setopt "$opt"
done
unset opt set_opts

if command -v intelli-shell >/dev/null 2>&1; then
  eval "$(intelli-shell init zsh)"
fi

if [[ $TERM != "dumb" ]] && command -v starship >/dev/null 2>&1; then
  eval "$(starship init zsh)"
fi

if command -v mcfly >/dev/null 2>&1; then
  eval "$(mcfly init zsh)"
fi

for profile in ${(z)NIX_PROFILES}; do
  if [[ -r "$profile/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]]; then
    source "$profile/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
    break
  fi
done

alias is="intelli-shell"
alias j="just"
alias kts="kotlinc -script"
