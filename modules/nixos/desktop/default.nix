{ lib, ... }:
{
  imports = [
    ./plasma.nix
    ./hyprland
  ];

  options.my.desktop = lib.mkOption {
    type = lib.types.enum [ "plasma" "hyprland" ];
    description = "Desktop environment or window manager used on this host.";
  };
}
