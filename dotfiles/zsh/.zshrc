# Home Manager links ~/.zshrc to this file via mkOutOfStoreSymlink.

zshrc_path="${(%):-%N}"
if [[ -z "${zshrc_path}" || "${zshrc_path}" == "zsh" ]]; then
  zshrc_path="${HOME}/.zshrc"
fi
zshrc_dir="${zshrc_path:A:h}"

if [[ -r "${zshrc_dir}/common.zsh" ]]; then
  zsh_cfg_dir="${zshrc_dir}"
elif [[ -r "${zshrc_dir}/zsh/common.zsh" ]]; then
  zsh_cfg_dir="${zshrc_dir}/zsh"
else
  zsh_cfg_dir="${HOME}/nix-config/dotfiles/zsh"
fi

if [[ -r "${zsh_cfg_dir}/common.zsh" ]]; then
  source "${zsh_cfg_dir}/common.zsh"
fi

case "$(uname -s)" in
  Darwin)
    if [[ -r "${zsh_cfg_dir}/darwin.zsh" ]]; then
      source "${zsh_cfg_dir}/darwin.zsh"
    fi
    ;;
  Linux)
    if [[ -r "${zsh_cfg_dir}/linux.zsh" ]]; then
      source "${zsh_cfg_dir}/linux.zsh"
    fi
    if [[ -e /etc/NIXOS && -r "${zsh_cfg_dir}/nixos.zsh" ]]; then
      source "${zsh_cfg_dir}/nixos.zsh"
    fi
    ;;
esac

host_name="${HOST:-$(hostname -s 2>/dev/null)}"
host_name="${host_name%%.*}"
if [[ -n "${host_name}" && -r "${zsh_cfg_dir}/hosts/${host_name}.zsh" ]]; then
  source "${zsh_cfg_dir}/hosts/${host_name}.zsh"
fi

unset host_name zsh_cfg_dir zshrc_dir zshrc_path
