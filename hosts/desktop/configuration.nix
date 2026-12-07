{ ... }:
{
  imports = [
    ./hardware-configuration.nix
    ./gpu.nix
    ../shared.nix
  ];

  system.stateVersion = "26.05";

  my.desktop = "hyprland";
}
