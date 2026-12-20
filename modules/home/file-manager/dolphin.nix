{ config, lib, pkgs, ... }:
let
  kwriteconfig = "${pkgs.kdePackages.kconfig}/bin/kwriteconfig6";
  viewProps = "${config.xdg.dataHome}/dolphin/view_properties/global/.directory";
  setView = "${kwriteconfig} --file ${lib.escapeShellArg viewProps}";
in
{
  xdg.mimeApps.defaultApplications."inode/directory" = [ "org.kde.dolphin.desktop" ];

  home.activation.dolphinSettings = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    run ${kwriteconfig} --file dolphinrc --group General --key EditableUrl true
    run ${kwriteconfig} --file dolphinrc --group General --key ShowFullPath true
    run ${kwriteconfig} --file dolphinrc --group General --key GlobalViewProps true
    run ${kwriteconfig} --file dolphinrc --group MainWindow --key MenuBar Disabled

    run ${kwriteconfig} --file ${lib.escapeShellArg viewProps} --group Settings --key HiddenFilesShown true
    run ${setView} --group Dolphin  --key Version 4
    run ${setView} --group Dolphin  --key SortRole creationtime
    run ${setView} --group Dolphin  --key SortOrder 1
  '';
}
