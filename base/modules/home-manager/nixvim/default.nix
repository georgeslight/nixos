{
  pkgs,
  pkgs-unstable,
  ...
}:
{
  imports = [
    ./options.nix
    ./keymaps.nix
    ./plugins.nix
  ];

  programs.nixvim = {
    enable = true;
    vimAlias = true;
    nixpkgs.pkgs = pkgs-unstable;
  };

  programs.git = {
    enable = true;
    settings = {
      merge.tool = "nvim";
      mergetool = {
        keepBackup = false;
        prompt = false;
        nvim.cmd = "nvim -d -c \"wincmd l\" -c \"norm ]c\" \"$LOCAL\" \"$MERGED\" \"$REMOTE\"";
      };
    };
  };
}
