#!/usr/bin/env bash
set -euo pipefail
# Real CPU utilization: sample /proc/stat twice over 2s.
read_cpu() {
  awk '/^cpu / {idle=$5+$6; total=0; for(i=2;i<=NF;i++) total+=$i; print total, idle; exit}' /proc/stat
}
r1=$(read_cpu) || exit 0
sleep 2
r2=$(read_cpu) || exit 0
t1=${r1%% *}; i1=${r1##* }
t2=${r2%% *}; i2=${r2##* }
dt=$((t2-t1)); di=$((i2-i1))
[[ "$dt" -gt 0 ]] || exit 0
awk -v dt="$dt" -v di="$di" 'BEGIN { v=((dt-di)/dt)*100; if(v<0)v=0; if(v>100)v=100; printf "%d", v }'
