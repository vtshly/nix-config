# Shared work-related shell setup.

# jenv
export PATH="${HOME}/.jenv/bin:${PATH}"
if command -v jenv >/dev/null 2>&1; then
  eval "$(jenv init -)"
fi

# pyenv
export PYENV_ROOT="${PYENV_ROOT:-$HOME/.pyenv}"
export PATH="${PYENV_ROOT}/bin:${PATH}"
if command -v pyenv >/dev/null 2>&1; then
  eval "$(pyenv init --path)"
fi
