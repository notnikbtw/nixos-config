{ config, lib, pkgs, ... }:
{
  config = lib.mkIf (config.my.desktop == "hyprland") {
    environment.systemPackages = with pkgs; [
      # grimblast's wrapper brings none of its tools, so they are listed here
      grim # used by ocr-extract.sh
      slurp # used by ocr-extract.sh
      grimblast
      hyprpicker # grimblast --freeze
      jq # grimblast reads hyprctl JSON
      satty
      tesseract
    ];
  };
}
