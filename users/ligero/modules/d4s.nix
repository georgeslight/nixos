{
  lib,
  buildGoModule,
  fetchFromGitHub,
}:

buildGoModule rec {
  pname = "d4s";
  version = "2026-22-06";

  src = fetchFromGitHub {
    owner = "jr-k";
    repo = "d4s";
    rev = "master";
    sha256 = "sha256-W803yozzsv0rpJam/6Vb1NayWxCKG/dUDi6ZfmEw7Qg=";
  };
  vendorHash = "sha256-OdjlW33gkV30hP8tPdv6qFEmStgCW4XyxCo2onV8X7w=";
  meta = {
    mainProgram = "d4s";
    description = "A fast, keyboard-driven terminal UI to manage Docker containers, Compose stacks, and Swarm services with the ergonomics of K9s.";
    homepage = "https://d4scli.io/";
    license = lib.licenses.asl20;
  };
}
