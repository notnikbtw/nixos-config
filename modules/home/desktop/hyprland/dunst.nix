{ osConfig, pkgs, ... }:
let
  fonts = osConfig.my.appearance.fonts;
  c = osConfig.my.appearance.themeSettings.colors;

  sattySaved = pkgs.writeShellScript "satty-saved" ''
    file=''${DUNST_BODY#*\'}
    file=''${file%\'*}
    [ -f "$file" ] || exit 0

    action=$(${pkgs.libnotify}/bin/notify-send -a Screenshot -i "$file" \
      -A default=Show "Edited screenshot saved" "$file")

    [ "$action" = default ] && ${pkgs.dbus}/bin/dbus-send --session \
      --dest=org.freedesktop.FileManager1 --type=method_call \
      /org/freedesktop/FileManager1 org.freedesktop.FileManager1.ShowItems \
      array:string:"file://$file" string:""
  '';
in
{
  services.dunst = {
    enable = true;
    settings = {
      global = {
        font = "${fonts.desktop.name} ${toString fonts.size}";
        origin = "top-right";
        offset = "(10, 10)";
        width = 360;
        frame_width = 2;
        frame_color = c.accent;
        separator_color = "frame";
        corner_radius = 0;
        padding = 10;
        horizontal_padding = 12;
        icon_position = "left";
        max_icon_size = 48;
        follow = "mouse";
        mouse_left_click = "do_action, close_current";
        mouse_right_click = "close_all";
      };
      urgency_low = {
        background = c.base;
        foreground = c.textDim;
        frame_color = c.border;
        timeout = 4;
      };
      urgency_normal = {
        background = c.base;
        foreground = c.text;
        timeout = 6;
      };
      urgency_critical = {
        background = c.base;
        foreground = c.textBright;
        frame_color = c.red;
        timeout = 0;
      };
      satty_saved = {
        appname = "satty";
        body = "File saved to *";
        format = "";
        script = "${sattySaved}";
      };
    };
  };
}
