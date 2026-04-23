{
  config,
  pkgs,
  pkgs-unstable,
  ...
}:

{
  home.packages = with pkgs; [
    tig
    ydiff
    pkgs-unstable.ec
  ];

  programs.lazygit = {
    enable = true;
    package = pkgs-unstable.lazygit;
    enableZshIntegration = true;
    settings = {
      gui = {
        sidePanelWidth = 0.2;
        nerdFontsVersion = 3;
        theme = {
          activeBorderColor = [ "#ff9e64" "bold" ];
          inactiveBorderColor = [ "#27a1b9" ];
          searchingActiveBorderColor = [ "#ff9e64" "bold" ];
          optionsTextColor = [ "#7aa2f7" ];
          selectedLineBgColor = [ "#283457" ];
          cherryPickedCommitFgColor = [ "#7aa2f7" ];
          cherryPickedCommitBgColor = [ "#bb9af7" ];
          markedBaseCommitFgColor = [ "#7aa2f7" ];
          markedBaseCommitBgColor = [ "#e0af68" ];
          unstagedChangesColor = [ "#db4b4b" ];
          defaultFgColor = [ "#c0caf5" ];
        };
      };
      git = {
        pagers = [
          {
            colorArg = "never";
            pager = "ydiff -p cat -s --wrap --width={{columnWidth}}";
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
