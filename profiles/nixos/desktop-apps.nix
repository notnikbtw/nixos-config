{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    librewolf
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
