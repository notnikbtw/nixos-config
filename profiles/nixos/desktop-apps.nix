{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    mpv
    vesktop
    obsidian
    prismlauncher
    libreoffice
    anki
    krita

    libnotify
    syncthingtray

    hicolor-icon-theme
  ];
}
