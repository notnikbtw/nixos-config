{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    mpv
    vesktop
    obsidian
    prismlauncher
    libreoffice
    # anki
    krita
    pixelorama
    metadata-cleaner

    libnotify
    syncthingtray

    hicolor-icon-theme
  ];
}
