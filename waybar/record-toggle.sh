#!/usr/bin/env bash

PIDFILE="$HOME/.cache/glasswing-recording.pid"
OUTDIR="$HOME/Videos/Recordings"

status() {
    if [[ -f "$PIDFILE" ]] && kill -0 "$(cat "$PIDFILE")" 2>/dev/null; then
        printf "{\"text\":\"● REC\",\"class\":\"recording\",\"tooltip\":\"Recording active — click to stop\"}\n"
    else
        rm -f "$PIDFILE"
        printf "{\"text\":\"● REC\",\"class\":\"stopped\",\"tooltip\":\"Click to start recording\"}\n"
    fi
}

toggle() {
    if [[ -f "$PIDFILE" ]] && kill -0 "$(cat "$PIDFILE")" 2>/dev/null; then
        kill -INT "$(cat "$PIDFILE")"
        rm -f "$PIDFILE"
        notify-send "Recording stopped"
        exit 0
    fi

    mkdir -p "$OUTDIR"
    FILE="$OUTDIR/Recording-$(date +%Y-%m-%d_%H-%M-%S).mp4"

    wl-screenrec -f "$FILE" > /tmp/wl-screenrec.log 2>&1 &
    PID=$!
    echo "$PID" > "$PIDFILE"

    sleep 1

    if ! kill -0 "$PID" 2>/dev/null; then
        rm -f "$PIDFILE"
        notify-send "Recording failed" "Check /tmp/wl-screenrec.log"
        exit 1
    fi

    notify-send "Recording started" "$FILE"
}

case "${1:-status}" in
    toggle) toggle ;;
    *) status ;;
esac
