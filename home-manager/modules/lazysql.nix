{ config, pkgs, ... }:

{
  programs.lazysql = {
    enable = true;
    package = pkgs.lazysql;
  };

}
