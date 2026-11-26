{
  pkgs,
  pkgs-unstable,
  lib,
  helix,
  ...
}:
let
  system = pkgs.stdenv.hostPlatform.system;

  helixPkg = helix.packages.${system}.default;

  lspPackages = [
    # Go
    pkgs-unstable.go
    pkgs-unstable.gopls
    pkgs-unstable.delve
    pkgs.gotools
    pkgs.golangci-lint
    pkgs.templ
    pkgs.gcc
    # Nix
    pkgs.nil
    pkgs.alejandra
    pkgs.nixfmt
    # Bash
    pkgs.bash-language-server
    # CSS ESLint HTML JSON MD
    pkgs.vscode-langservers-extracted
    # JS TS
    pkgs.typescript-language-server
    # TailwindCSS
    pkgs.tailwindcss-language-server
    # MD
    pkgs.marksman
    pkgs.deno
    # Hypr
    pkgs.hyprls
    # TOML
    pkgs.taplo
    # YAML
    pkgs.yaml-language-server
    pkgs.prettierd
    # Docker
    pkgs.docker-compose-language-service
    pkgs.dockerfile-language-server
    # SQL
    pkgs.python313Packages.sqlparse
    # Java
    pkgs.jdt-language-server
    pkgs.google-java-format
    pkgs-unstable.temurin-bin-25
    # Helix extras
    pkgs.hx-lsp
  ];

  wrappedHelix = pkgs.symlinkJoin {
    name = "helix-wrapped";
    paths = [ helixPkg ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/hx \
        --prefix PATH : ${lib.makeBinPath lspPackages}
    '';
  };
in
{
  imports = [
    ./config.nix
    ./languages.nix
  ];

  programs.helix = {
    enable = true;
    package = wrappedHelix;
  };
}
