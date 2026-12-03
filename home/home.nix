{ ... }:
{
  home.stateVersion = "26.05";

  imports = [
    ./settings.nix
    ./kitty.nix
    ./zsh.nix
    ./tmux.nix
    ./starship.nix
    ../modules/home/appearance
    ./btop.nix
    ./firefox.nix
    ./fastfetch.nix
    ./nvim.nix
  ];

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "video/mp4" = [ "mpv.desktop" ];
      "video/x-matroska" = [ "mpv.desktop" ];
      "video/webm" = [ "mpv.desktop" ];
      "audio/mpeg" = [ "mpv.desktop" ];
      "audio/flac" = [ "mpv.desktop" ];
      "application/pdf" = [ "firefox.desktop" ];
      "text/plain" = [ "code.desktop" ];
    };
  };
}
