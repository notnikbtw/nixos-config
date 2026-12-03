{ ... }:
{
  imports = [
    ./hardware-configuration.nix
    ./gpu.nix
    ../shared.nix
    ../../modules/nixos/desktop/plasma.nix
  ];

  system.stateVersion = "26.05";

  home-manager.users.nik.imports = [ ../../profiles/home/plasma.nix ];
}
