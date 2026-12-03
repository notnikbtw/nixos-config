{ config, lib, pkgs, ... }:
{
  config = lib.mkIf (config.my.fileManager == "dolphin") {
    environment.systemPackages = with pkgs.kdePackages; [
      dolphin
      dolphin-plugins # Git status in the file view
      kio-extras # MTP, SFTP, SMB and thumbnail support
      ffmpegthumbs # Video thumbnails
      kdegraphics-thumbnailers # PDF thumbnails
      kimageformats
      qtimageformats # WebP and AVIF
    ];

    # Outside Plasma, Dolphin's "Open with" menu is empty without the KDE menu file
    environment.etc."xdg/menus/applications.menu" = lib.mkIf (config.my.desktop != "plasma") {
      source = "${pkgs.kdePackages.plasma-workspace}/etc/xdg/menus/plasma-applications.menu";
    };

    home-manager.sharedModules = [ ../../home/file-manager/dolphin.nix ];
  };
}
