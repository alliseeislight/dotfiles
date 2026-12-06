#!/usr/bin/env bash
set -euo pipefail

# Read from theme.conf to stay in sync with SDDM theme
conf="/usr/share/sddm/themes/macos-lock/theme.conf"
[[ -r "$conf" ]] || conf="$HOME/macos-lock/theme.conf"

get_key() {
  local k="$1" def="$2"
  local v
  v=$(awk -F= -v k="$k" '$1==k {sub(/^[^=]*=/,""); print; exit}' "$conf" 2>/dev/null || true)
  if [[ -z "$v" ]]; then printf '%s' "$def"; else printf '%s' "$v"; fi
}

enabled=$(get_key weatherEnabled true | tr '[:upper:]' '[:lower:]')
[[ "$enabled" == "true" ]] || exit 0
city=$(get_key weatherCity Karuri)
lat=$(get_key weatherLat -1.11)
lon=$(get_key weatherLon 36.84)

url="https://api.open-meteo.com/v1/forecast?latitude=${lat}&longitude=${lon}&current=temperature_2m,weather_code&daily=temperature_2m_max,temperature_2m_min&timezone=auto&forecast_days=1"
json=$(curl -fsS --max-time 5 "$url" 2>/dev/null) || exit 0

python3 - "$city" "$json" <<'PY'
import json, sys
city = sys.argv[1]
try:
    obj = json.loads(sys.argv[2])
    cur = obj.get('current', {})
    daily = obj.get('daily', {})
    t = cur.get('temperature_2m')
    code = int(cur.get('weather_code'))
    hi = daily.get('temperature_2m_max', [None])[0]
    lo = daily.get('temperature_2m_min', [None])[0]
    if t is None: raise SystemExit(0)
    codes = {
        0:'Clear',1:'Partly Cloudy',2:'Partly Cloudy',3:'Cloudy',45:'Fog',48:'Fog',
        51:'Drizzle',53:'Drizzle',55:'Drizzle',56:'Drizzle',57:'Drizzle',
        61:'Rain',63:'Rain',65:'Rain',66:'Rain',67:'Rain',
        71:'Snow',73:'Snow',75:'Snow',77:'Snow',
        80:'Showers',81:'Showers',82:'Showers',
        95:'Thunderstorm',96:'Thunderstorm',99:'Thunderstorm'
    }
    cond = codes.get(code)
    if not cond: raise SystemExit(0)
    t = int(round(float(t)))
    line = f"{city}\n{t}°\n{cond}"
    if hi is not None and lo is not None:
        line += f"\nH:{int(round(float(hi)))}° L:{int(round(float(lo)))}°"
    print(line)
except Exception:
    pass
PY
