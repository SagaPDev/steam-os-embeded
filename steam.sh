#!/bin/bash
env MANGOHUD_CONFIGFILE=$(mktemp /tmp/mangohud.XXXXXXXX)\
    STEAM_MANGOAPP_PRESETS_SUPPORTED=1\
    STEAM_USE_MANGOAPP=1\
    STEAM_DISABLE_MANGOAPP_ATOM_WORKAROUND=1\
    STEAM_MANGOAPP_HORIZONTAL_SUPPORTED=1\
    STEAM_MULTIPLE_XWAYLANDS=1\
  gamescope\
    --backend sdl\
    --mangoapp\
    --xwayland-count 2\
    --prefer-output *,eDP-1\
    --force-grab-cursor -w 1360 -h 768 -f -e -r 60 --\
    steam\
      -gamepadui\
      -steamos3\
      -steampal\
      -steamdeck;\
mkdir -p "$(dirname "$MANGOHUD_CONFIGFILE")";\
echo "no_display" >"$MANGOHUD_CONFIGFILE"
