{
  buildGoModule,
  fetchFromGitea,
  lib,
  ...
}:

buildGoModule rec {
  pname = "gomodoro";
  version = "0.1.0";

  src = fetchFromGitea {
    domain = "codeberg.org";
    owner = "ligeros";
    repo = "gomodoro";
    rev = "main";
    hash = "sha256-LmEUD1gA3ugJaMHusjHjzqqmKnmYQNz+5+XXqIPiwAo=";
  };
  vendorHash = null;
}
