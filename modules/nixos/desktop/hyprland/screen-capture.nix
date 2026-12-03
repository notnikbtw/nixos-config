{ config, lib, pkgs, ... }:
{
  config = lib.mkIf (config.my.desktop == "hyprland") {
    environment.systemPackages = with pkgs; [
      grim
      slurp
      swappy
      tesseract
    ];
  };
}
