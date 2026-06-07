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
    hash = "sha256-Jl8QWfmlYYKXOw700clh5stlEhk7AtBdf6laeK7vRFo=";
  };
  vendorHash = null;
}
