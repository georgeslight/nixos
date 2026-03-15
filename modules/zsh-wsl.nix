{ config, ... }:

{
  # Add JetBrains IDEA alias only for WSL
  programs.zsh = {
    initContent = ''
      idea() {
        /run/current-system/sw/bin/idea-oss "$@" & disown
      }
    '';
  };
  # shellAliases = {
    # idea = "\"/mnt/c/Program Files/JetBrains/\"IntelliJ\\ IDEA\\ Community\\ Edition*\"/bin/idea64.exe\"";
    # idea = "/run/current-system/sw/bin/idea-oss";
  # };
}
