{
  imports = [
    ./hypr.nix
    ./waybar.nix
    ./dunst.nix
    ./rofi.nix
    ./satty.nix
  ];

  home.pointerCursor.hyprcursor.enable = true;

  # Viewers installed by modules/nixos/desktop/hyprland; without these,
  # images fall back to whatever registers first
  xdg.mimeApps.defaultApplications =
    let
      loupe = [ "org.gnome.Loupe.desktop" ];
      fileRoller = [ "org.gnome.FileRoller.desktop" ];
    in
    {
      "image/png" = loupe;
      "image/jpeg" = loupe;
      "image/gif" = loupe;
      "image/webp" = loupe;
      "image/avif" = loupe;
      "image/heic" = loupe;
      "image/jxl" = loupe;
      "image/bmp" = loupe;
      "image/tiff" = loupe;
      "image/svg+xml" = loupe;

      "application/zip" = fileRoller;
      "application/x-tar" = fileRoller;
      "application/x-7z-compressed" = fileRoller;
      "application/x-rar" = fileRoller;
    };

  qt = {
    enable = true;
    platformTheme.name = "gtk3";
  };
}
