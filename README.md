# NixOS dotfiles

<a href="https://www.notnikbtw.dev" target="_blank" rel="noopener noreferrer">
  <img src="https://www.notnikbtw.dev/buttons/notnik.png" alt="!Nik - 88x31 Button" width="88" height="31" />
</a>

[![NixOS Unstable](https://img.shields.io/badge/NixOS-unstable-blue.svg?logo=nixos&logoColor=white)](https://nixos.org)
[![License - MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

My personal modular NixOS configuration for desktop and laptop

## Stack

- **Desktop:** Hyprland on both hosts (KDE Plasma is still available via `my.desktop`)
- **Session:** tuigreet, Waybar, Rofi, Dunst, Hyprlock, Hypridle, awww wallpapers
- **File Manager:** Dolphin (path bar, hidden files, thumbnails)
- **Apps:** Firefox, Zed, Loupe, mpv, File Roller
- **Terminal:** Kitty
- **Shell & Prompt:** Zsh + Starship
- **Multiplexer:** Tmux
- **Storage:** Btrfs on LUKS (zstd compression, `noatime`, monthly scrub), Snapper snapshots of `/home`, zram swap

## Choosing Features per Host

Each host sets options in `hosts/<hostname>/configuration.nix`. Everything has a default except the desktop:

```nix
my.desktop = "hyprland";            # required: "hyprland" or "plasma"
my.fileManager = "dolphin";         # default

my.appearance = {
  theme = "gruvbox";                # any folder in modules/home/appearance/themes/
  fonts.size = 13;                  # UI font size (default 11)
  fonts.terminalSize = 13.5;        # Kitty font size (default 12)
  cursorSize = 32;
};
```

## Project Structure

```
hosts/<hostname>/        hardware, stateVersion and the host's my.* choices
hosts/shared.nix         modules every host imports
modules/nixos/           NixOS modules; feature modules define my.* options
  desktop/               my.desktop: plasma.nix, hyprland/
  file-manager/          my.fileManager: dolphin.nix
  appearance.nix         my.appearance
modules/home/            Home Manager parts of those features (attached by the NixOS module)
profiles/nixos/          package sets: cli, development, desktop-apps, workstation
home/                    user programs: kitty, zsh, tmux, nvim, firefox, ...
users/                   user accounts
```

## Storage & Snapshots

Defined in [`modules/nixos/btrfs-snapper.nix`](modules/nixos/btrfs-snapper.nix): `compress=zstd` and `noatime` on `/`, `/home` and `/nix`, a monthly `btrfs scrub` (`sudo btrfs scrub status /`), and hourly read-only Snapper snapshots of `/home`. A daily cleanup keeps:

| Host | Hourly | Daily | Weekly | Goes back |
|---|---|---|---|---|
| `desktop` | 24 | 14 | 4 | ~1 month |
| `laptop` | 12 | 7 | 0 | 1 week |

Snapshot Management

```bash
sudo snapper -c home list                                          # find the snapshot <number>
sudo cp -a /home/.snapshots/<number>/snapshot/$USER/path/to/file ~/path/to/   # restore, keeping your ownership
sudo snapper -c home create -d "before cleanup"                    # manual snapshot (never auto-deleted)
sudo snapper -c home delete <number>
```

**Excluding folders:** nested Btrfs subvolumes are not part of snapshots. Re-downloadable data is excluded by turning its folder into a subvolume, with the app closed:
```bash
cd ~/.local/share/Steam/steamapps
for d in common shadercache; do
  mv "$d" "$d.old" && btrfs subvolume create "$d" && cp -a --reflink=always "$d.old/." "$d/"
done
# check that games launch, then: rm -rf common.old shadercache.old
```
`steamapps/compatdata` stays included, because Proton games keep their save files there.

## Aliases

Defined in [`home/zsh.nix`](home/zsh.nix):

| Command | Description |
|---|---|
| `nrs` | Build, show the package diff and switch (`nh os switch`) |
| `nrb` | Build without switching, to check that the configuration builds (`nh os build`) |
| `nru` | Update flake inputs, show the package diff and switch (`nh os switch --update`) |
| `nfu` | Update flake inputs only, without building (`nix flake update`) |
| `ta` / `tls` | Attach to (or create) the `main` tmux session / list sessions |
| `y` | Yazi that changes the current directory on exit |
| `ll` / `la` / `tree` | `eza` listings with details and git status / tree view |
| `cat` | `bat` with syntax highlighting |
| `ollama <command>` | Starts the Ollama container (NVIDIA GPU, API on `127.0.0.1:11434`) and runs the command |
| `ollama-stop` | Stops the container and frees GPU VRAM |

## Installing on a New Machine

1. Clone the repository:
   ```bash
   nix-shell -p git --run "git clone https://github.com/notnikbtw/nixos-config.git ~/.config/nixos"
   ```
2. Create `hosts/<hostname>/` with a `configuration.nix` and `gpu.nix` (copy an existing host), pick the options (see [Choosing Features per Host](#choosing-features-per-host)), and register the host in `flake.nix`:
   ```nix
   <hostname> = mkHost { hostname = "<hostname>"; };
   ```
   Keep `system.stateVersion` at the NixOS version the machine was first installed with.
3. Generate the hardware configuration (disks, LUKS, kernel modules) and add the new files to git, since flakes only see tracked files:
   ```bash
   cd ~/.config/nixos
   sudo nixos-generate-config --show-hardware-config > hosts/<hostname>/hardware-configuration.nix
   nix-shell -p git --run "git add hosts/<hostname> flake.nix"
   ```
4. Build and activate (flakes are not enabled yet on a fresh install):
   ```bash
   sudo env NIX_CONFIG="experimental-features = nix-command flakes" nixos-rebuild boot --flake ~/.config/nixos#<hostname>
   ```
5. Reboot and log in through tuigreet, which starts Hyprland. Monitors and host-specific binds live in `modules/home/desktop/hyprland/hypr/lua/hosts/<hostname>.lua`. `/home/.snapshots` is created automatically; exclude Steam games before the first snapshots if needed (see [Storage & Snapshots](#storage--snapshots))

## Contributing

Issues, ideas and pull requests are very welcome :3 

Feel free to steal any scripts, modules, or keybindings for your own configuration!

## License

Distributed under the MIT License. See [LICENSE](LICENSE) for details
