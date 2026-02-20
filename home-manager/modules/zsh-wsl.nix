{ config, ... }:

{
  # Add JetBrains IDEA alias only for WSL
  programs.zsh.shellAliases = {
    idea = "\"/mnt/c/Program Files/JetBrains/\"IntelliJ\\ IDEA\\ Community\\ Edition*\"/bin/idea64.exe\"";
  };
}
