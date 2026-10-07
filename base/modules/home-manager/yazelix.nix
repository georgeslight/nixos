{
  config,
  pkgs,
  lib,
  inputs,
  ...
}:

let
  yazellixDir = "${config.home.homeDirectory}/.config/yazelix";
  yzxCorePath = "${yazellixDir}/nushell/scripts/core/yazelix.nu";

  yazellixToml = pkgs.writeText "yazelix.toml" ''
    [core]
    recommended_deps = true
    yazi_extensions = true
    yazi_media = false
    debug_mode = false

    # [editor]
    # command = ""

    [shell]
    default_shell = "zsh"
    extra_shells = []

    [terminal]
    terminals = ["kitty"]
    manage_terminals = false
    config_mode = "user"

    [zellij]
  #   disable_tips = true
    rounded_corners = true
    theme = "tokyo-night"
    default_mode = "locked"

    [yazi]
    plugins = ["git"]
    theme = "tokyo-night"
    sort_by = "natural"

    [helix]
    mode = "release"
  '';
in
{
  home.packages = [
    inputs.devenv.packages.${pkgs.stdenv.hostPlatform.system}.devenv
    pkgs.nushell
  ];

  # # Add yzx function to zsh so it persists across terminal sessions
  # programs.zsh.initExtra = ''
  #   # Yazelix: source config inside yazelix shell, yzx command always available
  #   if [ -n "$IN_YAZELIX_SHELL" ]; then
  #     source "${yazellixDir}/shells/zsh/yazelix_zsh_config.zsh"
  #   fi
  #   yzx() {
  #       nu -c "use ${yzxCorePath} *; yzx $*"
  #   }
  # '';

  home.activation.yazelix = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    # Yazelix requires .bashrc to exist and be writable for shell hook setup
    if [ ! -f "${config.home.homeDirectory}/.bashrc" ]; then
      touch "${config.home.homeDirectory}/.bashrc"
    fi
    # Clone yazelix if not present
    if [ ! -d "${yazellixDir}" ]; then
      ${pkgs.git}/bin/git clone https://github.com/luccahuguet/yazelix "${yazellixDir}"
    fi
    # Place config (overwrite to keep it declarative)
    cp -f "${yazellixToml}" "${yazellixDir}/yazelix.toml"
  '';

  programs.zsh.initExtra = ''
    # Run yazelix setup once after rebuild
    YAZELIX_SETUP_MARKER="${config.home.homeDirectory}/.cache/yazelix-setup-done"
    if [ ! -f "$YAZELIX_SETUP_MARKER" ] && [ -f "${yazellixDir}/nushell/scripts/core/start_yazelix.nu" ]; then
      ${pkgs.nushell}/bin/nu "${yazellixDir}/nushell/scripts/core/start_yazelix.nu" --setup-only
      mkdir -p "$(dirname "$YAZELIX_SETUP_MARKER")"
      touch "$YAZELIX_SETUP_MARKER"
    fi

    # yzx wrapper: delegates to the nushell yzx command
    yzx() {
      ${pkgs.nushell}/bin/nu -c "use ${yzxCorePath} *; yzx $*"
    }
  '';
}
