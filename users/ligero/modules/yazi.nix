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
    hash = "sha256-LbCVhePTIF4cGhbwQWVEbcG3h2bi8VTY/sRk3CPPgps=";
  };
  # Fetch the restore plugin
  restorePlugin = pkgs.fetchFromGitHub {
    owner = "boydaihungst";
    repo = "restore.yazi";
    rev = "master";
    hash = "sha256-1qi7wnFAc8z9mFq1mbBQqQIsSe5uyTogmsSiNXS7F0w=";
  };
  # Fetch the restore plugin
  mountPlugin =
    (pkgs.fetchFromGitHub {
      owner = "yazi-rs";
      repo = "plugins";
      rev = "main";
      hash = "sha256-svc7I2E+tVMEUWUvIS6i3oTGfLq13eaI61T0c1MQ8qQ=";
    })
    + "/mount.yazi";
in
{

  programs.yazi = {
    enable = true;
    package = pkgs-unstable.yazi;
    shellWrapperName = "y";

    settings = {
      theme = {
        flavor.dark = "tokyonight";
      };
    };
    # This will copy the entire repo to yazi/flavors/tokyonight.yazi
    flavors.tokyonight = tokyonightRepo;
    # Configure plugins
    plugins = {
      restore = restorePlugin;
      mount = mountPlugin;
    };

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
      pdf = [
        {
          run = "okular \"$@\"";
          desc = "Okular";
          for = "unix";
        }
      ];
    };

    settings.open = {
      rules = [
        {
          mime = "application/pdf";
          use = [ "pdf" "edit" ];
        }
        {
          mime = "*/*";
          use = [ "edit" ];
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
        {
          on = "m";
          run = "plugin mount";
          desc = "Mount manager";
        }
      ];
    };
  };

  home.packages = [
    # pkgs.yaziPlugins.restore
    pkgs.trash-cli
    pkgs.udisks
  ];
}
