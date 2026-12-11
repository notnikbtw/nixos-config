{ ... }:
{
  home.stateVersion = "26.05";

  imports = [
    ./kitty.nix
    ./zsh.nix
    ./tmux.nix
    ./starship.nix
    ./btop.nix
    ./firefox.nix
    ./fastfetch.nix
    ./nvim.nix
    ./direnv.nix
    ./zed.nix
  ];

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "video/mp4" = [ "mpv.desktop" ];
      "video/x-matroska" = [ "mpv.desktop" ];
      "video/webm" = [ "mpv.desktop" ];
      "video/quicktime" = [ "mpv.desktop" ]; # .mov, phone videos
      "video/x-msvideo" = [ "mpv.desktop" ]; # .avi
      "audio/mpeg" = [ "mpv.desktop" ];
      "audio/flac" = [ "mpv.desktop" ];
      "application/pdf" = [ "firefox.desktop" ];
      # Explicit, otherwise firefox-secondary (which also declares text/html) can win
      "text/html" = [ "firefox.desktop" ];
      "application/xhtml+xml" = [ "firefox.desktop" ];
      "x-scheme-handler/http" = [ "firefox.desktop" ];
      "x-scheme-handler/https" = [ "firefox.desktop" ];
      "text/plain" = [ "dev.zed.Zed.desktop" ];
    };
  };
}
