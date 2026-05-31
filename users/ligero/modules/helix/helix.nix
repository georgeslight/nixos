{
  config,
  pkgs,
  pkgs-unstable,
  inputs,
  ...
}:
# let
#   java_lsp = pkgs.rustPlatform.buildRustPackage {
#     pname = "java_lsp";
#     version = "unstable";
#     src = pkgs.fetchFromGitHub {
#       owner = "emilycares";
#       repo = "java_lsp";
#       rev = "main";
#       hash = "sha256-AY4Ed5rUdiIjqV7EP3ePSgHTM+OhBndCXAooqZMkYjo=";
#     };
#     cargoHash = "sha256-S1HwBNtoiZGKHfrLM6CfCtOta4nk9vN4WP/PRE1jxzo=";
#     doCheck = false;
#   };
# in

{
  imports = [
    ./config.nix
    ./languages.nix
  ];

  programs.helix = {
    enable = true;
    package = inputs.helix.packages.${pkgs.stdenv.hostPlatform.system}.default;
    # package = pkgs-unstable.helix;
  };

  home.packages = [
    # Go
    pkgs.gopls # Language Server
    pkgs-unstable.delve # Debugger
    pkgs.gotools # Go development tools (Formatter)
    pkgs.golangci-lint # Linter (for CLI)
    # Go Templ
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
    # Prettierd
    pkgs.prettierd
    # Docker
    pkgs.docker-compose-language-service
    pkgs.dockerfile-language-server
    # SQL
    pkgs.python313Packages.sqlparse

    # Java
    pkgs.jdt-language-server
    pkgs.google-java-format
    pkgs.temurin-bin-21
    # java_lsp
    # TODO georges check scooter for project wide search

    # LSP AI
    # pkgs-unstable.lsp-ai
    # LSP tool providing custom code snippets and Code Actions for Helix Editor
    pkgs.hx-lsp
  ];

  # # For Remap Caps-Lock to Esc
  # services.keyd = {
  #   enable = true;
  #   package = pkgs.keyd;
  #   keyboards.default = {
  #     ids = [ "*" ];
  #     settings = {
  #       main = {
  #         # Maps capslock to escape when pressed and control when held.
  #         capslock = "overload(control, esc)";
  #         # Remaps the escape key to capslock
  #         esc = "capslock";
  #       };
  #     };
  #   };
  # };
}
