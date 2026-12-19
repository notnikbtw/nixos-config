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
    metadata-cleaner

    libnotify
    syncthingtray

    hicolor-icon-theme
  ];
}
