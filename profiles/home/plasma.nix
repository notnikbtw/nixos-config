{ pkgs, ... }:
{
  imports = [
    ../../modules/home/desktop/plasma
  ];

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

    "inode/directory" = [ "org.kde.dolphin.desktop" ];
  };
}
