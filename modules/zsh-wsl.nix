{ config, pkgs, ... }:

{
  programs.zsh = {
    sessionVariables = {
      JAVA_HOME = "${pkgs.temurin-bin-17}";
    };
  };
}
