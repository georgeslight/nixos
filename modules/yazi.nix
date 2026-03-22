{
  config,
  pkgs,
  pkgs-unstable,
  ...
}:

let
  tokyonightRepo = pkgs.fetchFromGitHub {
    owner = "mingo99";
    repo = "tokyonight.yazi";
    rev = "main";
    hash = "sha256-aTB4hh/aRb06wzD9C4rD9tahZo9kjkHwR25e8XcZixo=";
  };
  # Fetch the restore plugin
  restorePlugin = pkgs.fetchFromGitHub {
    owner = "boydaihungst";
    repo = "restore.yazi";
    rev = "master";
    hash = "sha256-1qi7wnFAc8z9mFq1mbBQqQIsSe5uyTogmsSiNXS7F0w=";
  };
in
{

  programs.yazi = {
    enable = true;
    package = pkgs-unstable.yazi;

    settings = {
      theme = {
        flavor.dark = "tokyonight";
      };
    };
    # This will copy the entire repo to yazi/flavors/tokyonight.yazi
    flavors.tokyonight = tokyonightRepo;
    # Configure plugins
    plugins.restore = restorePlugin;

    # Set hx as the default editor
    settings.opener = {
      edit = [
        {
          run = "hx \"$@\"";
          desc = "hx";
          block = true;
          for = "unix";
        }
        {
          run = "$EDITOR \"$@\"";
          desc = "$EDITOR";
          block = true;
          for = "unix";
        }
      ];
    };
    keymap = {
      mgr.prepend_keymap = [
        {
          on = "u";
          run = "plugin restore";
          desc = "Restore last deleted files/folders";
        }
        # Optional: Add interactive restore with overwrite capability
        {
          on = [
            "D"
            "u"
          ];
          run = "plugin restore -- --interactive";
          desc = "Restore deleted files/folders (Interactive)";
        }
      ];
    };
  };

  home.packages = [
    # pkgs.yaziPlugins.restore
    pkgs.trash-cli
  ];
}
