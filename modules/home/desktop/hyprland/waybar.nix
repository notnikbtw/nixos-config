{ config, osConfig, lib, pkgs, ... }:
let
  fonts = osConfig.my.appearance.fonts;
  # Only hosts with a battery and a backlight run power-profiles-daemon (see hosts/laptop)
  mobile = osConfig.services.power-profiles-daemon.enable;
  mood = "${config.xdg.configHome}/waybar/mood.sh";

  c = osConfig.my.appearance.themeSettings.colors;
  colorDefs = lib.concatStrings
    (lib.mapAttrsToList (name: value: "@define-color ${name} ${value};\n") c);

  calendar = pkgs.writeShellScript "waybar-calendar" ''
    today=$(date +%-d)
    body=$(cal -m | tail -n +2 | sed -E "s/(^|[^0-9])($today)([^0-9]|$)/\\1<span foreground='${c.accent}'><b>\\2<\/b><\/span>\\3/")
    notify-send -a Calendar -t 10000 -h string:x-dunst-stack-tag:calendar \
      "$(date '+%A, %d %B %Y')" "<tt>$body</tt>"
  '';


  dnd = pkgs.writeShellScript "waybar-dnd" ''
    if [ "''${1:-}" = toggle ]; then
      dunstctl set-paused toggle
      pkill -RTMIN+9 waybar
    elif [ "$(dunstctl is-paused)" = true ]; then
      echo '{"text":"󰂛","tooltip":"Do not disturb: on, '"$(dunstctl count waiting)"' waiting","class":"on"}'
    else
      echo '{"text":"󰂚","tooltip":"Do not disturb: off","class":"off"}'
    fi
  '';
in
{
  xdg.configFile."waybar/mood.sh" = {
    source = ./waybar/mood.sh;
    executable = true;
  };

  programs.waybar = {
    enable = true;
    systemd.enable = true;

    settings.mainBar = {
      layer = "top";
      position = "top";
      height = 2 * fonts.size + 8;
      spacing = 12;

      modules-left = [ "hyprland/workspaces" "custom/mood" ];
      modules-center = [ "clock" ];
      # Right: indicators and toggles, then system, then devices
      modules-right =
        [ "privacy" "custom/dnd" "idle_inhibitor" "cpu" "memory" ]
        ++ lib.optionals mobile [ "power-profiles-daemon" "battery" "backlight" ]
        ++ [ "wireplumber" "bluetooth" "network" "tray" ];

      "hyprland/workspaces" = {
        all-outputs = true;
        sort-by-number = true;
        format = "{icon}";
        format-icons = { active = ""; } // lib.genAttrs (map toString (lib.range 1 10)) (n: n);
        persistent-workspaces = lib.genAttrs (map toString (lib.range 1 5)) (_: [ ]);
      };

      "custom/dnd" = {
        exec = "${dnd}";
        return-type = "json";
        interval = 10;
        signal = 9;
        on-click = "${dnd} toggle";
        on-click-right = "dunstctl history-pop";
      };

      idle_inhibitor = {
        format = "{icon}";
        format-icons = { activated = "󰅶"; deactivated = "󰅶"; };
        tooltip-format-activated = "Stay awake: on";
        tooltip-format-deactivated = "Stay awake: off";
      };

      privacy = {
        icon-size = fonts.size;
        modules = [
          { type = "screenshare"; }
          { type = "audio-in"; }
        ];
      };

      clock = {
        format = "{:%H:%M}";
        tooltip = false;
        on-click = "${calendar}";
      };

      "custom/mood" = {
        exec = mood;
        return-type = "json";
        escape = true;
        interval = 10;
        signal = 8;
        on-click = "${mood} next";
      };

      cpu = { format = " {usage}%"; interval = 5; };
      memory = { format = " {percentage}%"; interval = 5; };

      power-profiles-daemon = {
        format = "{icon}";
        format-icons = {
          default = "";
          performance = "";
          balanced = "";
          power-saver = "";
        };
        tooltip-format = "Power profile: {profile}";
      };

      battery = {
        format = "{icon} {capacity}%";
        format-charging = "󱐋 {capacity}%";
        format-icons = [ "󰂎" "󰁺" "󰁼" "󰁾" "󰂀" "󰂂" "󰁹" ];
        states = { warning = 25; critical = 10; };
      };

      backlight = {
        format = "{icon} {percent}%";
        format-icons = [ "󰃞" "󰃟" "󰃝" "󰃠" ];
        tooltip = false;
      };

      wireplumber = {
        format = "{icon} {volume}%";
        format-muted = "󰝟";
        format-icons = [ "󰕿" "󰖀" "󰕾" ];
        scroll-step = 5;
        on-click = "pavucontrol";
        on-click-right = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
      };

      bluetooth = {
        format = "󰂯";
        format-off = "󰂲";
        format-disabled = "󰂲";
        format-connected = "󰂱 {num_connections}";
        tooltip-format-connected = "{device_enumerate}";
        tooltip-format-enumerate-connected = "{device_alias}";
        on-click = "blueman-manager";
      };

      network = {
        format-wifi = "{icon}";
        format-icons = [ "󰤟" "󰤢" "󰤥" "󰤨" ];
        format-ethernet = "󰈀";
        format-disconnected = "󰤮";
        format-disabled = "󰤭";
        tooltip-format-wifi = "{essid} ({signalStrength}%)";
        tooltip-format-ethernet = "{ifname}: {ipaddr}";
        on-click = "networkmanager_dmenu";
        on-click-right = "nm-connection-editor";
      };

      tray.spacing = 8;
    };

    style = colorDefs + ''
      * {
        font-family: "${fonts.desktop.name} Propo", "${fonts.desktop.name}";
        font-size: ${toString fonts.size}px;
        min-height: 0;
        border: none;
        border-radius: 0;
      }

      window#waybar {
        background: @base;
        color: @text;
      }

      .modules-left { margin-left: 10px; }
      .modules-right { margin-right: 10px; }

      #workspaces button {
        padding: 0 5px;
        color: @textBright;
        font-weight: bold;
        background: transparent;
      }
      #workspaces button.empty { color: @muted; font-weight: normal; }
      #workspaces button.active { color: @textBright; }
      #workspaces button.urgent { color: @red; }
      #workspaces button:hover { background: @surface; }

      #clock { color: @textBright; font-weight: bold; }
      #custom-mood { color: @purple; }
      #custom-mood.happy { color: @green; }
      #custom-mood.busy { color: @orange; }
      #custom-mood.sad { color: @red; }
      #custom-mood.sleepy { color: @blue; }
      #custom-dnd.on { color: @accent; }
      #custom-dnd.off { color: @muted; }
      #idle_inhibitor.activated { color: @accent; }
      #idle_inhibitor.deactivated { color: @muted; }
      #privacy-item { color: @red; }
      #wireplumber.muted, #bluetooth.off, #bluetooth.disabled, #network.disconnected, #network.disabled { color: @muted; }
      #battery.warning { color: @orange; }
      #battery.critical { color: @red; }
      #battery.charging { color: @green; }

      tooltip {
        background: @surface;
        border: 1px solid @border;
      }
    '';
  };
}
