{ ... }:
{
  imports = [
    # Base system
    ../profiles/nixos/common.nix
    ../modules/nixos/nix-policy.nix
    ../modules/nixos/nh.nix
    ../modules/nixos/boot.nix
    ../modules/nixos/btrfs-snapper.nix
    ../modules/nixos/zsh.nix
    ../modules/nixos/appearance.nix

    # Users
    ../users/nik
    ../users/tux

    # Services
    ../profiles/nixos/workstation.nix
    ../modules/nixos/desktop
    ../modules/nixos/desktop/bluetooth.nix
    ../modules/nixos/file-manager
    ../modules/nixos/services/syncthing.nix
    ../modules/nixos/docker.nix
    ../modules/nixos/steam.nix

    # Packages
    ../profiles/nixos/cli.nix
    ../profiles/nixos/development.nix
    ../profiles/nixos/desktop-apps.nix
  ];

  networking.networkmanager.enable = true;
  time.timeZone = "Europe/Berlin";
  programs.localsend.enable = true;

  home-manager.users.nik.imports = [ ../home/home.nix ];
}
