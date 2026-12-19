{ config, lib, pkgs, ... }:
{
  imports = [ ./screen-capture.nix ];

  config = lib.mkIf (config.my.desktop == "hyprland") {
    services.greetd = {
      enable = true;
      settings = {
        default_session = {
          command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --cmd start-hyprland";
          user = "greeter";
        };
      };
    };

    programs.hyprland = {
      enable = true;
      xwayland.enable = true;
    };

    services.blueman.enable = true;

    services.gvfs.enable = true;

    services.gnome.gnome-keyring.enable = true;
    security.pam.services.greetd.enableGnomeKeyring = true;

    systemd.services = lib.mapAttrs' (name: _:
      lib.nameValuePair "home-manager-${name}" {
        environment.GIO_USE_VFS = "local";
      }) config.home-manager.users;

    home-manager.sharedModules = [ ../../../home/desktop/hyprland ];

    environment.systemPackages = with pkgs; [
      hyprlock
      awww
      hyprsunset
      (rofi.override { plugins = [ rofi-calc ]; })

      libqalculate
      wtype
      brightnessctl
      playerctl
      networkmanagerapplet
      networkmanager_dmenu
      pavucontrol
      wdisplays
      file-roller
      loupe
      glib
    ];

    # Without UWSM nothing activates graphical-session.target, which
    # xdg-desktop-portal needs (screen sharing). autostart.lua starts this target.
    systemd.user.targets.hyprland-session = {
      description = "Hyprland compositor session";
      bindsTo = [ "graphical-session.target" ];
      wants = [ "graphical-session-pre.target" ];
      after = [ "graphical-session-pre.target" ];
    };

    # programs.hyprland already adds the hyprland and gtk portals and their
    # config (hyprland first, then gtk); listing them again breaks the build
    xdg.portal.enable = true;

    environment.sessionVariables = {
      NIXOS_OZONE_WL = "1";
    };
  };
}
