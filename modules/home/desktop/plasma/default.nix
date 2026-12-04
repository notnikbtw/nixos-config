{ osConfig, ... }:
let
  scheme = osConfig.my.appearance.themeSettings.kdeColorScheme;
in
{
  # Plasma itself is configured in System Settings; this only makes the
  # theme's color scheme available there
  xdg.dataFile."color-schemes/${scheme.name}.colors".source = scheme.file;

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
