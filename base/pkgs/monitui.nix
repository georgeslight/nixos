{ rustPlatform, fetchFromGitHub, ... }:

rustPlatform.buildRustPackage rec {
  pname = "monitui";
  version = "unstable-2026-03-15";

  src = fetchFromGitHub {
    owner = "nathaniel-fargo";
    repo = "monitui";
    rev = "main";
    hash = "sha256-2DMN1Ss8yX4ht2cjH/jaq8pqyMc20yroneFKLSU2pig=";
  };

  cargoHash = "sha256-YMtw8Hsqzi0rVdwVzxfETFlNDS4DCaLoHzT+s+9L2+g=";
}
