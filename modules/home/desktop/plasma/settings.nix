
{ config, lib, pkgs, ... }:

let
  inherit (pkgs) coreutils;

  snapshot = pkgs.linkFarm "plasma-settings" {
    kcminputrc = ./kcminputrc;
    kdeglobals = ./kdeglobals;
    kglobalshortcutsrc = ./kglobalshortcutsrc;
    kwinrc = ./kwinrc;

    plasmarc = pkgs.replaceVars ./plasmarc {
      configHome = config.xdg.configHome;
    };
  };
in
{
  home.activation.restorePlasma =
    lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      plasma_config=${lib.escapeShellArg config.xdg.configHome}
      plasma_snapshot=${snapshot}
      plasma_stamp=${lib.escapeShellArg "${config.xdg.stateHome}/plasma-settings"}

      if [[ "$(${coreutils}/bin/readlink -- "$plasma_stamp" || true)" != "$plasma_snapshot" ]]; then
        run ${coreutils}/bin/mkdir -p -- \
          "$plasma_config" \
          ${lib.escapeShellArg config.xdg.stateHome}

        for source in "$plasma_snapshot"/*; do
          name="''${source##*/}"
          target="$plasma_config/$name"

          if ! ${pkgs.diffutils}/bin/cmp -s -- "$source" "$target"; then
            run ${coreutils}/bin/install \
              --backup=numbered -m 0600 -T -- "$source" "$target"
          fi
        done

        run ${coreutils}/bin/ln -sfnT -- \
          "$plasma_snapshot" "$plasma_stamp"
      fi
    '';
}
