{ config, lib, pkgs, user, ... }:

{
  home-manager.users.${user.name} = {
    home.packages = with pkgs; [
      smplayer
    ];
  };
}
