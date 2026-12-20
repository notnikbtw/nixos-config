{ config, lib, pkgs, ... }:
let
  cfg = config.my.appearance;
  themesDir = ../home/appearance/themes;

  namedPackage = lib.types.submodule {
    options = {
      name = lib.mkOption { type = lib.types.str; };
      package = lib.mkOption { type = lib.types.package; };
    };
  };
in
{
  options.my.appearance.theme = lib.mkOption {
    type = lib.types.enum (lib.attrNames (lib.filterAttrs (_: type: type == "directory") (builtins.readDir themesDir)));
    default = "gruvbox";
    description = "Color theme: terminal and app configs, wallpapers, GTK theme and KDE color scheme.";
  };

  options.my.appearance.themeSettings = lib.mkOption {
    type = lib.types.attrs;
    readOnly = true;
    internal = true;
    description = "The selected theme's folder (path) and its theme.nix values.";
  };

  options.my.appearance.icons = lib.mkOption {
    type = namedPackage;
    default = {
      name = "pixora-dark";
      package = pkgs.callPackage ../home/appearance/icons/pixora-icons.nix { };
    };
    description = "Active icon theme. The name is the theme's directory in share/icons.";
  };

  options.my.appearance.extraIconThemes = lib.mkOption {
    type = lib.types.listOf lib.types.package;
    default = [ pkgs.papirus-icon-theme ];
    description = "Icon themes installed alongside the active one, selectable in settings.";
  };

  options.my.appearance.cursor = lib.mkOption {
    type = namedPackage;
    default = {
      name = "MeguminCursor";
      package = pkgs.callPackage ../home/appearance/cursors/megumin-cursor.nix { };
    };
    description = "Cursor theme. The name is the theme's directory in share/icons.";
  };

  options.my.appearance.cursorSize = lib.mkOption {
    type = lib.types.int;
    default = 32;
    description = "Cursor size in pixels.";
  };

  options.my.appearance.fonts = {
    mono = lib.mkOption {
      type = namedPackage;
      default = { name = "FiraCode Nerd Font"; package = pkgs.nerd-fonts.fira-code; };
      description = "Monospace font for terminals and code.";
    };
    ui = lib.mkOption {
      type = namedPackage;
      default = { name = "Noto Sans"; package = pkgs.noto-fonts; };
      description = "Proportional font for the user interface.";
    };
    desktop = lib.mkOption {
      type = namedPackage;
      default = cfg.fonts.mono;
      defaultText = lib.literalExpression "config.my.appearance.fonts.mono";
      description = "Font of the desktop shell: Waybar, rofi, Dunst and hyprlock. Terminals and code keep the mono font.";
    };
    size = lib.mkOption {
      type = lib.types.int;
      default = 11;
      description = "Base UI font size.";
    };
    terminalSize = lib.mkOption {
      type = lib.types.number;
      default = 12.0;
      description = "Terminal font size.";
    };
  };

  config = {
    my.appearance.themeSettings =
      let path = themesDir + "/${cfg.theme}";
      in import (path + "/theme.nix") { inherit pkgs; } // { inherit path; };

    home-manager.sharedModules = [ ../home/appearance ];

    fonts = {
      enableDefaultPackages = true;
      packages = [
        cfg.fonts.mono.package
        cfg.fonts.desktop.package
        cfg.fonts.ui.package
        pkgs.noto-fonts-color-emoji
      ];
    };
  };
}
