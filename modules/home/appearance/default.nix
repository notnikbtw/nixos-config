{ config, osConfig, pkgs, ... }:
let
  cursor = config.home.pointerCursor;
  fonts = osConfig.my.appearance.fonts;
  icons = osConfig.my.appearance.icons;
  theme = "${./themes/gruvbox}";
  gtkSettings = builtins.readFile ./themes/gruvbox/gtk3.ini + ''
    gtk-icon-theme-name=${icons.name}
    gtk-cursor-theme-name=${cursor.name}
    gtk-cursor-theme-size=${toString cursor.size}
  '';
in
{
  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    x11.enable = true;
    inherit (osConfig.my.appearance.cursor) name package;
    size = osConfig.my.appearance.cursorSize;
  };

  home.packages = with pkgs; [
    gruvbox-gtk-theme
    icons.package
    adwaita-icon-theme
  ] ++ osConfig.my.appearance.extraIconThemes;

  dconf.settings = {
    "org/gnome/desktop/interface" = {
      icon-theme = icons.name;
      cursor-theme = cursor.name;
      cursor-size = cursor.size;
      color-scheme = "prefer-dark";
      font-name = "${fonts.ui.name} ${toString fonts.size}";
      document-font-name = "${fonts.ui.name} ${toString fonts.size}";
      monospace-font-name = "${fonts.mono.name} ${toString fonts.size}";
    };
  };

  fonts.fontconfig = {
    enable = true;
    defaultFonts = {
      monospace = [ fonts.mono.name "Noto Color Emoji" ];
      sansSerif = [ fonts.ui.name "Noto Color Emoji" ];
      serif = [ "DejaVu Serif" "Noto Color Emoji" ];
      emoji = [ "Noto Color Emoji" ];
    };
  };

  xdg.configFile."themes/current".source = theme;

  xdg.dataFile."wallpapers" = {
    source = "${theme}/wallpapers";
    recursive = true;
  };

  xdg.configFile."gtk-3.0/settings.ini".text = gtkSettings;
  xdg.configFile."gtk-4.0/settings.ini".text = gtkSettings;
}
