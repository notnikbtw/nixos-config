{ pkgs }:
{
  dark = true;

  gtk = {
    name = "Gruvbox-Dark";
    package = pkgs.gruvbox-gtk-theme;
  };

  # Palette for the configs Nix generates (Waybar, Dunst, Hyprland borders).
  # Role names, not Gruvbox names, so another theme can fill the same keys.
  colors = {
    base = "#1d2021"; # bar and notification background
    surface = "#282828"; # hover, tooltip
    overlay = "#3c3836"; # inactive window border
    border = "#504945"; # tooltip and low-urgency frame
    muted = "#7c6f64"; # empty workspace, "off" states
    textDim = "#d5c4a1";
    text = "#ebdbb2";
    textBright = "#fbf1c7";
    accent = "#fabd2f";
    orange = "#fe8019";
    red = "#fb4934";
    green = "#b8bb26";
    blue = "#83a598";
    purple = "#d3869b";
  };

  kdeColorScheme = {
    name = "Gruvbox";
    file = "${pkgs.kde-gruvbox}/share/color-schemes/Gruvbox.colors";
  };
}
