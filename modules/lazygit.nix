{
  config,
  pkgs,
  pkgs-unstable,
  ...
}:

{
  home.packages = with pkgs; [ tig ];

  programs.lazygit = {
    enable = true;
    package = pkgs-unstable.lazygit;
    settings = {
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
