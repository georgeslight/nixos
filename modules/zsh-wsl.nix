{ config, pkgs, ... }:

{
  programs.zsh = {
    shellAliases = {
      docker = "/run/current-system/sw/bin/docker";
    };
  };
}
