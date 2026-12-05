function rw; pkill -x glass-widgets; sleep 1; setsid ~/.local/bin/glass-widgets >/tmp/glass-widgets.log 2>&1 &; end
