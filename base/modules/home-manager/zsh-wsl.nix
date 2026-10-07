{ config, pkgs, ... }:

{
  programs.zsh = {
    shellAliases = {
      docker = "/run/current-system/sw/bin/docker";
      powershell = "/mnt/c/Windows/System32/WindowsPowerShell/v1.0/powershell.exe";
    };
  };
}
