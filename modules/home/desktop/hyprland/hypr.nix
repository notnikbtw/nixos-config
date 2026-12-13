{ config, osConfig, pkgs, hostname, ... }:
{
  home.packages = with pkgs; [
    hyprpolkitagent
    cliphist
    wl-clipboard
    pipes-rs # used by hypr/scripts/screensaver.sh
  ];

  services.hypridle.enable = true;
  systemd.user.services.hypridle.Unit.X-Restart-Triggers = [ "${./hypr/hypridle.conf}" ];

  xdg.configFile."hypr/hyprland.lua".source  = ./hypr/hyprland.lua;
  xdg.configFile."hypr/hypridle.conf".source = ./hypr/hypridle.conf;
  xdg.configFile."hypr/hyprlock.conf".source = ./hypr/hyprlock.conf;
  xdg.configFile."hypr/host.lua".text = ''
    return "${hostname}"
  '';
  xdg.configFile."hypr/cursor.lua".text = ''
    return { name = "${config.home.pointerCursor.name}", size = ${toString config.home.pointerCursor.size} }
  '';
  xdg.configFile."hypr/fonts.conf".text = ''
    $fontMono = ${osConfig.my.appearance.fonts.mono.name}
  '';
  xdg.configFile."hypr/lua".source           = ./hypr/lua;
  xdg.configFile."hypr/scripts".source       = ./hypr/scripts;
}
