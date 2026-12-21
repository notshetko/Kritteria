#!/usr/bin/env bash
set -u

old_pid="$(pgrep -f '^qs -c end4-pC( |$)' | head -n 1)"
setsid env qsConfig=kritteria-v2 qs -c kritteria-v2 --no-color \
    >/tmp/kritteria-v2-qs.log 2>&1 < /dev/null &
sleep 0.8

if [ -n "$old_pid" ]; then
    kill "$old_pid" 2>/dev/null || true
fi
