{ pkgs, ... }:

pkgs.buildGoModule rec {
  pname = "chronos";
  version = "2025-04-07";

  src = pkgs.fetchFromGitHub {
    owner = "samuelstranges";
    repo = "chronos";
    rev = "main";
    sha256 = "sha256-yHvHJZJYFxX3uCGT4TrU/MYwVNeYQG3/azX4gSXbU1c=";
  };

  vendorHash = "sha256-9Y+ni/48niSNvYy50bleJmfBGWozLLu8efHQf0EZfFs=";
  meta = {
    mainProgram = "chronos";
    description = "A terminal calendar and event viewer";
    homepage = "https://github.com/samuelstranges/chronos";
    license = pkgs.lib.licenses.mit;
  };
}
