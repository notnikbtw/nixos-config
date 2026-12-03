{ lib, ... }:
{
  imports = [
    ./dolphin.nix
  ];

  options.my.fileManager = lib.mkOption {
    type = lib.types.enum [ "dolphin" ];
    default = "dolphin";
    description = "Graphical file manager, also used as the default handler for folders.";
  };
}
