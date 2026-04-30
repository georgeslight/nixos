{
  config,
  pkgs,
  lib,
  ...
}:
let
  repoDir = "${config.home.homeDirectory}/.config/minimax";
  configDir = "${config.xdg.configHome}/nvim-minimax";

  runtimeDeps = with pkgs; [
    git
    curl
    unzip
    ripgrep
    fd
    fzf
    tree-sitter
    gcc
  ];

  nvim-minimax = pkgs.writeShellScriptBin "nmax" ''
    export NVIM_APPNAME=nvim-minimax
    export PATH=${lib.makeBinPath runtimeDeps}:$PATH
    exec ${pkgs.neovim}/bin/nvim "$@"
  '';
in
{
  home.packages = [
    pkgs.neovim
    nvim-minimax
  ];

  home.activation.minimaxSetup = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    if [ ! -d "${repoDir}" ]; then
      run ${pkgs.git}/bin/git clone --filter=blob:none \
        https://github.com/nvim-mini/MiniMax "${repoDir}"
    fi

    if [ ! -f "${configDir}/init.lua" ]; then
      run env \
        NVIM_APPNAME=nvim-minimax \
        PATH=${lib.makeBinPath [ pkgs.git pkgs.curl pkgs.unzip ]}:$PATH \
        ${pkgs.neovim}/bin/nvim \
        -l "${repoDir}/setup.lua"
    fi
  '';
}
