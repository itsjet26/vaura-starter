#!/bin/bash
# beat.sh <seconds> <name>: stays up that long with a small request every 20 s, and says the longest time it stood still.
t0=$(date +%s); last=$t0; gap=0; at=$t0
while [ $(($(date +%s) - t0)) -lt "$1" ]; do
  curl -s -m 15 -o /dev/null https://github.com/robots.txt; sleep 20
  n=$(date +%s); d=$((n - last)); [ $d -gt $gap ] && gap=$d && at=$last; last=$n
done
echo "TEST $2: asked for $1 s, took $(($(date +%s) - t0)) s, longest standstill $gap s from $(date -u -d @$at +%H:%M:%S), ended $(date -u +%H:%M:%S) UTC"
