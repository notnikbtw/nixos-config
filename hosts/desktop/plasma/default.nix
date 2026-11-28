{ config, lib, pkgs, ... }:

let
  inherit (pkgs) coreutils;
  wallpaperPaths = { configHome = config.xdg.configHome; };
  snapshot = pkgs.linkFarm "desktop-plasma-settings" {
    kactivitymanagerdrc = ./kactivitymanagerdrc;
    kcminputrc = ./kcminputrc;
    kdeglobals = ./kdeglobals;
    kglobalshortcutsrc = ./kglobalshortcutsrc;
    kwinrc = ./kwinrc;
    "plasma-org.kde.plasma.desktop-appletsrc" =
      pkgs.replaceVars ./plasma-org.kde.plasma.desktop-appletsrc wallpaperPaths;
    plasmarc = pkgs.replaceVars ./plasmarc wallpaperPaths;
    plasmashellrc = ./plasmashellrc;
  };
in
{
  # Plasma needs writable settings. Restore the snapshot when its contents change.
  home.activation.restoreDesktopPlasma = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    plasma_config=${lib.escapeShellArg config.xdg.configHome}
    plasma_snapshot=${snapshot}
    plasma_stamp=${lib.escapeShellArg "${config.xdg.stateHome}/desktop-plasma-settings"}

    if [[ "$(${coreutils}/bin/readlink -- "$plasma_stamp" || true)" != "$plasma_snapshot" ]]; then
      run ${coreutils}/bin/mkdir -p -- "$plasma_config" ${lib.escapeShellArg config.xdg.stateHome}

      for source in "$plasma_snapshot"/*; do
        name="''${source##*/}"
        target="$plasma_config/$name"

        # Keep existing Activities. The snapshot supplies the default on a fresh install.
        if [[ "$name" == kactivitymanagerdrc && -e "$target" ]]; then
          continue
        fi

        if ! ${pkgs.diffutils}/bin/cmp -s -- "$source" "$target"; then
          run ${coreutils}/bin/install --backup=numbered -m 0600 -T -- "$source" "$target"
        fi
      done

      run ${coreutils}/bin/ln -sfnT -- "$plasma_snapshot" "$plasma_stamp"
    fi
  '';
}
