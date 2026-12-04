{ osConfig, lib, pkgs, ... }:
let
  kwriteconfig = "${pkgs.kdePackages.kconfig}/bin/kwriteconfig6";
  appearance = osConfig.my.appearance;
  inherit (appearance) fonts;

  # Qt font string: family, point size, then Qt's defaults (normal weight, no style)
  qtFont = font: "${font.name},${toString fonts.size},-1,5,400,0,0,0,0,0,0,0,0,0,0,1";
  ui = lib.escapeShellArg (qtFont fonts.ui);
  mono = lib.escapeShellArg (qtFont fonts.mono);
in
{
  imports = [
    ./settings.nix
  ];

  # Runs after the settings snapshot is restored, so these values win over it
  home.activation.plasmaAppearance = lib.hm.dag.entryAfter [ "writeBoundary" "restorePlasma" ] ''
    run ${kwriteconfig} --file kdeglobals --group Icons --key Theme ${lib.escapeShellArg appearance.icons.name}
    run ${kwriteconfig} --file kcminputrc --group Mouse --key cursorTheme ${lib.escapeShellArg appearance.cursor.name}
    run ${kwriteconfig} --file kcminputrc --group Mouse --key cursorSize ${toString appearance.cursorSize}

    run ${kwriteconfig} --file kdeglobals --group General --key font ${ui}
    run ${kwriteconfig} --file kdeglobals --group General --key menuFont ${ui}
    run ${kwriteconfig} --file kdeglobals --group General --key toolBarFont ${ui}
    run ${kwriteconfig} --file kdeglobals --group WM --key activeFont ${ui}
    run ${kwriteconfig} --file kdeglobals --group General --key fixed ${mono}
  '';

  xdg.dataFile."color-schemes/Gruvbox.colors".source = "${pkgs.kde-gruvbox}/share/color-schemes/Gruvbox.colors";

  xdg.configFile."kxkbrc".text = ''
    [Layout]
    DisplayNames=,
    LayoutList=us,ua
    Use=true
    VariantList=,
  '';

  xdg.mimeApps.defaultApplications = {
    "image/png" = [ "org.kde.gwenview.desktop" ];
    "image/jpeg" = [ "org.kde.gwenview.desktop" ];
    "image/gif" = [ "org.kde.gwenview.desktop" ];
    "image/webp" = [ "org.kde.gwenview.desktop" ];

    "application/zip" = [ "org.kde.ark.desktop" ];
    "application/x-tar" = [ "org.kde.ark.desktop" ];
    "application/x-7z-compressed" = [ "org.kde.ark.desktop" ];
    "application/x-rar" = [ "org.kde.ark.desktop" ];
  };
}
