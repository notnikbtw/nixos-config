{ config, lib, pkgs, ... }:
let
  cfg = config.my.appearance;

  # A font or theme: the name programs refer to, plus the package providing it
  namedPackage = lib.types.submodule {
    options = {
      name = lib.mkOption { type = lib.types.str; };
      package = lib.mkOption { type = lib.types.package; };
    };
  };
in
{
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
    home-manager.sharedModules = [ ../home/appearance ];

    fonts = {
      enableDefaultPackages = true;
      packages = [
        cfg.fonts.mono.package
        cfg.fonts.ui.package
        pkgs.noto-fonts-color-emoji
      ];
    };
  };
}
