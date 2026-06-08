{ pkgs, ... }:

{
  services.keyd = {
    enable = true;
    package = pkgs.keyd;
    keyboards.default = {
      ids = [ "*" ];
      settings = {
        main = {
          capslock = "overload(control, esc)"; # Maps capslock to escape when pressed and control when held
          esc = "capslock"; # Remaps the escape key to capslock
        };
      };
    };
  };
}
