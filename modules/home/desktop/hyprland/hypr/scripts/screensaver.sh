#!/usr/bin/env bash
# Fullscreen pipes-rs on every monitor, started by hypridle.
# Usage: screensaver.sh start <idle-seconds> | stop
#
# Hyprland counts a newly mapped window as user activity, so opening the
# screensaver makes hypridle fire on-resume at once and restart its timers.
# To undo that, `start` marks itself as starting (so that `stop` ignores the
# false resume) and then restores the idle time with force_idle.
set -u
self=$(realpath "$0")
starting="${XDG_RUNTIME_DIR:-/tmp}/screensaver.starting"

count() { hyprctl clients | grep -c "class: screensaver"; }

case "${1:-}" in
  start)
    idle="${2:?usage: screensaver.sh start <idle-seconds>}"
    [ "$(count)" -gt 0 ] && exit 0
    touch "$starting"

    # One kitty per monitor, placed on that monitor's active workspace
    hyprctl eval "for _, m in ipairs(hl.get_monitors()) do
      hl.exec_cmd('kitty --class screensaver $self run',
        { workspace = m.active_workspace.id .. ' silent', fullscreen = true })
    end" >/dev/null

    # Wait (max ~3 s) until every monitor has its window
    monitors=$(hyprctl monitors | grep -c "^Monitor")
    for _ in $(seq 30); do
      [ "$(count)" -ge "$monitors" ] && break
      sleep 0.1
    done

    sleep 0.3
    hyprctl dispatch "hl.dsp.force_idle($idle)" >/dev/null
    rm -f "$starting"
    ;;
  stop)
    [ -e "$starting" ] && exit 0
    pkill -f "kitty --class screensaver"
    ;;
  run)
    exec pipes-rs --color-mode ansi
    ;;
esac
