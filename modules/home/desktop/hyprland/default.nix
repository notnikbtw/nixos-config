{
  imports = [
    ./hypr.nix
    ./waybar.nix
    ./dunst.nix
    ./rofi.nix
  ];

  home.pointerCursor.hyprcursor.enable = true;

  qt = {
    enable = true;
    platformTheme.name = "gtk3";
  };
}
