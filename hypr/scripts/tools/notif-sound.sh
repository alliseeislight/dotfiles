#!/bin/bash
# Play the Glass notification sound, then pass the notification to the dynamic pill.
SOUND="$HOME/Music/startup sound/universfield-new-notification-040-493469.mp3"
[ -f "$SOUND" ] && /usr/bin/paplay "$SOUND" >/dev/null 2>&1 &

printf '%s sound=%s summary=%s\n' "$(date -Is)" "$SOUND" "${SWAYNC_SUMMARY:-}" \
    >> /tmp/glass-notify-sound.log 2>/dev/null

if [ -f "$HOME/.config/hypr/scripts/tools/notif" ]; then
    exec /usr/bin/python3 "$HOME/.config/hypr/scripts/tools/notif" "$@"
fi
