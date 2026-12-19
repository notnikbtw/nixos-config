# Satty, the screenshot editor opened from hypr/scripts/screenshot.sh
{
  xdg.configFile."satty/config.toml".text = ''
    [general]
    early-exit = ["all"]
    copy-command = "wl-copy"
    output-filename = "~/Pictures/Screenshots/Edited/%Y-%m-%d_%H-%M-%S.png"
    pan-step-size = -50.0
  '';
}
