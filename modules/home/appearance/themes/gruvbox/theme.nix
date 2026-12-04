{ pkgs }:
{
  dark = true;

  gtk = {
    name = "Gruvbox-Dark";
    package = pkgs.gruvbox-gtk-theme;
  };

  kdeColorScheme = {
    name = "Gruvbox";
    file = "${pkgs.kde-gruvbox}/share/color-schemes/Gruvbox.colors";
  };
}
