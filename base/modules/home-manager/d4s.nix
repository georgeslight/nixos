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
    sha256 = "sha256-dhvbkqcsm3eOYnzgFMjEnx/zf3TpgWAPRyzyKmwGg1o=";
  };
  vendorHash = "sha256-kHCFFnwPGXSHNOhm1vKm8dBsRki8fQB0pA9rub85LXQ=";
  meta = {
    mainProgram = "d4s";
    description = "A fast, keyboard-driven terminal UI to manage Docker containers, Compose stacks, and Swarm services with the ergonomics of K9s.";
    homepage = "https://d4scli.io/";
    license = lib.licenses.asl20;
  };
}
