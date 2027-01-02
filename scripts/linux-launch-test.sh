#!/bin/sh
# Start the Crossly desktop app on a machine with no screen and require that it stays up and shows its window.
#
#   sh scripts/linux-launch-test.sh <command> [args...]      start the app: the "Crossly — Device" window must appear
#   LINK=crossly://open sh scripts/linux-launch-test.sh      open a link through the installed desktop entry instead:
#                                                            the seller window ("Crossly") must appear
#
# Used by .github/workflows/desktop.yml for the .deb, .rpm, AppImage, AUR package and snap. Needs Xvfb, xdotool,
# dbus-daemon and (for LINK) gio. The session bus is put under /run/user/<uid> so a confined snap can reach it too.
set -u
WAIT=${WAIT:-30}
PROC=${PROC:-crossly-desktop}
uid=$(id -u)
if [ -z "${XDG_RUNTIME_DIR:-}" ]; then
  XDG_RUNTIME_DIR=/run/user/$uid
  if [ ! -d "$XDG_RUNTIME_DIR" ]; then
    if [ "$uid" = 0 ]; then mkdir -p "$XDG_RUNTIME_DIR"; else sudo -n mkdir -p "$XDG_RUNTIME_DIR" && sudo -n chown "$uid" "$XDG_RUNTIME_DIR"; fi || XDG_RUNTIME_DIR=$(mktemp -d)
  fi
  chmod 700 "$XDG_RUNTIME_DIR"
  export XDG_RUNTIME_DIR
fi
export DISPLAY=:99
Xvfb :99 -screen 0 1366x768x24 -ac -nolisten tcp > /dev/null 2>&1 &
xvfb=$!
bus=
if [ -z "${DBUS_SESSION_BUS_ADDRESS:-}" ]; then
  rm -f "$XDG_RUNTIME_DIR/bus"
  dbus-daemon --session --address="unix:path=$XDG_RUNTIME_DIR/bus" --nofork > /dev/null 2>&1 &
  bus=$!
  export DBUS_SESSION_BUS_ADDRESS="unix:path=$XDG_RUNTIME_DIR/bus"
fi
sleep 3

if [ -n "${LINK:-}" ]; then
  want=${WANT:-'^Crossly$'}
  scheme=${LINK%%:*}
  echo "handler of x-scheme-handler/$scheme: $(xdg-mime query default "x-scheme-handler/$scheme" 2>/dev/null)"
  gio open "$LINK" > app.log 2>&1 &
else
  want=${WANT:-'^Crossly .+ Device$'}
  "$@" > app.log 2>&1 &
fi
sleep "$WAIT"

fail=0
pids=$(pgrep -x "$PROC" | tr '\n' ' ')
if [ -n "$pids" ]; then echo "$PROC is running after $WAIT s (pid $pids)"; else echo "::error::$PROC is not running after $WAIT s"; fail=1; fi
echo "windows:"
found=0
for w in $(xdotool search --name '.*' 2> /dev/null); do
  n=$(xdotool getwindowname "$w" 2> /dev/null)
  [ -n "$n" ] || continue
  echo "  $n | $(xdotool getwindowgeometry "$w" 2> /dev/null | tr '\n' ' ')"
  if echo "$n" | grep -Eq "$want"; then found=1; fi
done
if [ "$found" = 1 ]; then echo "the expected window ($want) is there"; else echo "::error::no window matching $want"; fail=1; fi
echo "app output:"; sed -n '1,60p' app.log

pkill -x "$PROC"; sleep 2; pkill -9 -x "$PROC"; pkill -x crossly-agent
[ -n "$bus" ] && kill "$bus" 2> /dev/null
kill "$xvfb" 2> /dev/null
exit $fail
