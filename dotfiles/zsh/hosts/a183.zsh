# Host-specific overrides for a183.
if [[ -n "${zsh_cfg_dir:-}" && -r "${zsh_cfg_dir}/work.zsh" ]]; then
  source "${zsh_cfg_dir}/work.zsh"
fi
