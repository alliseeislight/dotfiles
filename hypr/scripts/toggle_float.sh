#!/usr/bin/env bash
# Toggle floating; when entering float mode, resize to 3/4 of original size and center.

export PATH="/usr/bin:/bin:/usr/local/bin:$PATH"
log=/tmp/toggle_float.log
echo "--- $(date) ---" >> "$log"

info=$(/usr/bin/hyprctl activewindow -j 2>/dev/null) || { echo "no activewindow" >> "$log"; exit 0; }
[ -z "$info" ] || [ "$info" = "null" ] && { echo "empty info" >> "$log"; exit 0; }

read -r was_floating w h <<<"$(/usr/bin/python3 - "$info" <<'PY'
import json, sys, subprocess
d = json.loads(sys.argv[1])
floating = bool(d.get('floating'))
size = d.get('size') or [800, 600]
# 3/4 of the original (current) size
w, h = int(size[0] * 0.75), int(size[1] * 0.75)
w = max(w, 320)
h = max(h, 240)
# cap to monitor
mon_w, mon_h = 1920, 1080
mon_id = d.get('monitor')
try:
    mons = json.loads(subprocess.check_output(['/usr/bin/hyprctl', 'monitors', '-j'], text=True))
    mon = None
    for m in mons:
        if mon_id is not None and m.get('id') == mon_id:
            mon = m
            break
    if mon is None:
        for m in mons:
            if m.get('focused'):
                mon = m
                break
    if mon:
        scale = mon.get('scale') or 1
        mon_w = int(mon.get('width', mon_w) / scale)
        mon_h = int(mon.get('height', mon_h) / scale)
except Exception:
    pass
w = min(w, mon_w - 40)
h = min(h, mon_h - 80)
print('true' if floating else 'false', w, h)
PY
)"

echo "was_floating=$was_floating w=$w h=$h" >> "$log"

/usr/bin/hyprctl dispatch 'hl.dsp.window.float({action="toggle"})' >>"$log" 2>&1

if [ "$was_floating" = "false" ]; then
  # Was tiled -> now floating: resize to 3/4 and center
  sleep 0.05
  /usr/bin/hyprctl --batch "dispatch hl.dsp.window.resize({x=${w},y=${h},relative=false}); dispatch hl.dsp.window.center()" >>"$log" 2>&1
  echo "resized+centered" >> "$log"
fi
