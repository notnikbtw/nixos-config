{ pkgs, lib, ... }:
{
  programs.zed-editor = {
    enable = true;
    extraPackages = with pkgs; [ nixd nixfmt ];
    userSettings = {
      telemetry = {
        diagnostics = false;
        metrics = false;
      };
      node = {
        path = lib.getExe pkgs.nodejs;
        npm_path = lib.getExe' pkgs.nodejs "npm";
      };
      languages.Nix.language_servers = [ "nixd" "!nil" ];
      lsp.nixd.settings.formatting.command = [ "nixfmt" ];
    };
  };
}
