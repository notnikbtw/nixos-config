{ config, lib, pkgs, ... }:
{
  config = lib.mkIf (config.my.desktop == "hyprland") {
    programs.thunar = {
      enable = true;
      plugins = with pkgs; [
        thunar-archive-plugin
        thunar-volman
      ];
    };

    services.tumbler.enable = true;
    services.gvfs.enable = true;

    environment.systemPackages = with pkgs; [
      ffmpegthumbnailer
      webp-pixbuf-loader
      librsvg
    ];
  };
}
