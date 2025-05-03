{ pkgs, ... }:

let
  customPackages = import ./custom-packages/default.nix { inherit pkgs; };
in
{
  environment.systemPackages = with pkgs; [
    ripgrep
    fd
    jq
    yq
    eza
    fzf
    lsd
    wget
    go # Golang
    customPackages.moor
  ];
}
