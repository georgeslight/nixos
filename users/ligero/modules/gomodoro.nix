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
    hash = "sha256-Foj6f5GEnk9Lb3XE62lRfmMjl72HQts1er7LAhJPjEM=";
  };
  vendorHash = null;
}
