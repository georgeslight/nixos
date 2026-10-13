{ config, pkgs, ... }:

{
  programs.zsh = {
    shellAliases = {
      docker = "/run/current-system/sw/bin/docker";
      powershell = "/mnt/c/Windows/System32/WindowsPowerShell/v1.0/powershell.exe";
    };
    # WSL default (10240) runs out fast under k9s/fsnotify-heavy tools.
    initContent = ''
      ulimit -n 65536
    '';
  };
}
