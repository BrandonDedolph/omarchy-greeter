#!/bin/bash
# lib/login-session: Omarchy's own session command, or the same one ourselves.
source "$(dirname "$0")/lib.sh"
mkdir -p "$TMP/bin" "$TMP/splash"
# shellcheck disable=SC2016  # expanded by the stand-ins
printf '#!/bin/bash\necho "class=$XDG_SESSION_CLASS $*"\n' > "$TMP/bin/systemd-cat"
printf '#!/bin/bash\necho own\n' > "$TMP/splash/login-session"
chmod +x "$TMP/bin/systemd-cat" "$TMP/splash/login-session"
run() { env -u XDG_SESSION_CLASS PATH="$TMP/bin:$PATH" OMARCHY_GREETER_SPLASH="$TMP/$1" bash "$REPO/lib/login-session"; }
equal "Omarchy's own session command" "own" "$(run splash)"
equal "without it: the same command, with the session class" \
  "class=user --identifier=omarchy-session uwsm start -g -1 -e -D Hyprland hyprland.desktop" "$(run missing)"
finish
