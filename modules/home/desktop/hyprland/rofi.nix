{ osConfig, ... }:
let
  inherit (osConfig.my.appearance) fonts icons;
in
{
  xdg.configFile."rofi/font.rasi".text = ''
    * {
        font: "${fonts.desktop.name} ${toString fonts.size}";
    }
  '';
  xdg.configFile."rofi/icons.rasi".text = ''
    configuration {
        icon-theme: "${icons.name}";
    }
  '';

  xdg.configFile."rofi/config.rasi".source = ./rofi/config.rasi;
  xdg.configFile."rofi/powermenu.rasi".source = ./rofi/powermenu.rasi;
  xdg.configFile."rofi/powermenu.sh" = {
    source = ./rofi/powermenu.sh;
    executable = true;
  };
  xdg.configFile."rofi/wallpapers.rasi".source = ./rofi/wallpapers.rasi;
  xdg.configFile."rofi/wallpaper-switcher.sh" = {
    source = ./rofi/wallpaper-switcher.sh;
    executable = true;
  };
  xdg.configFile."rofi/clipboard.sh" = {
    source = ./rofi/clipboard.sh;
    executable = true;
  };
  xdg.configFile."rofi/calc.rasi".source = ./rofi/calc.rasi;
  xdg.configFile."rofi/calc.sh" = {
    source = ./rofi/calc.sh;
    executable = true;
  };
  xdg.configFile."rofi/hub.rasi".source = ./rofi/hub.rasi;
  xdg.configFile."rofi/hub.sh" = {
    source = ./rofi/hub.sh;
    executable = true;
  };
  xdg.configFile."networkmanager-dmenu/config.ini".text = ''
    [dmenu]
    dmenu_command = rofi -dmenu -i
    highlight = True
    wifi_icons = 󰤯󰤟󰤢󰤥󰤨
    format = {icon}  {name}  {sec}

    [dmenu_passphrase]
    obscure = True

    [editor]
    gui_if_available = True
    gui = nm-connection-editor
  '';
}
