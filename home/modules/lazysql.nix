{ config, pkgs, ... }:

{
  home.packages = [
    pkgs.lazysql
  ];

}
