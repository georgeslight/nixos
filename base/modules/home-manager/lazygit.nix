{
  pkgs,
  pkgs-unstable,
  ...
}:

{
  home.packages = with pkgs; [
    tig
    ydiff
    pkgs-unstable.ec
    neovim-remote
  ];

  programs.lazygit = {
    enable = true;
    package = pkgs-unstable.lazygit;
    enableZshIntegration = true;
    settings = {
      gui = {
        sidePanelWidth = 0.2;
        nerdFontsVersion = "3";
        # Theme colors are managed by Stylix (stylix.targets.lazygit).
      };
      os = {
        editPreset = "nvim-remote";
      };
      git = {
        diffRenderers = [
          {
            colorArg = "never";
            command = "ydiff -p cat -s --wrap --width={{columnWidth}}";
          }
        ];
        log = {
          showGraph = "always";
        };
      };
      customCommands = [
        {
          key = "b";
          command = "tig blame -- {{.SelectedFile.Name}}";
          context = "files";
          description = "blame file at tree";
          # subprocess = true;
          output = "terminal";
        }
        {
          key = "b";
          command = "tig blame {{.SelectedSubCommit.Sha}} -- {{.SelectedCommitFile.Name}}";
          context = "commitFiles";
          description = "blame file at revision";
          # subprocess = true;
          output = "terminal";
        }
        {
          key = "B";
          command = "tig blame -- {{.SelectedCommitFile.Name}}";
          context = "commitFiles";
          description = "blame file at tree";
          # subprocess = true;
          output = "terminal";
        }
      ];
    };
  };
}
