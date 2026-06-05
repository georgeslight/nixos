{
  buildGoModule,
  fetchFromGitea,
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
    hash = "sha256-5VstKtBciD+3yhjoJXFORsGRihz9dhVHM9Zyp2LM64Q=";
  };
  vendorHash = null;
}
