#!/bin/bash
# Stop the tlbb_src game started by start.sh: Login, billing, Server, World (TERM, then KILL),
# ShareMemory last through exit.cmd so that it saves every character to the DB.
set -u
ROOT=$(cd "$(dirname "$0")" && pwd)
RUN=${1:-$ROOT/run/current}
S=$ROOT/Server
log() { echo "[game-stop $(date +%H:%M:%S)] $*" | tee -a "$RUN/run.log"; }
stop_pid() { local f=$RUN/$1.pid n=$2 p; [ -f "$f" ] || return 0; p=$(cat "$f")
  [ "$(cat /proc/$p/comm 2>/dev/null)" = "$n" ] || { log "$n (pid $p) not running"; return 0; }
  kill -TERM "$p"; for i in $(seq 40); do kill -0 "$p" 2>/dev/null || break; sleep 0.5; done
  kill -0 "$p" 2>/dev/null && { kill -KILL "$p"; log "$n KILL"; } || log "$n down"; }
stop_pid login Login
bp=$(ss -ltnp | grep -E '"billing"' | grep -o 'pid=[0-9]*' | head -1 | cut -d= -f2)
if [ -n "$bp" ] && [ "$(readlink /proc/$bp/cwd)" = "$ROOT" ]; then kill -TERM "$bp"; sleep 2; log "billing down (pid $bp)"; fi
stop_pid server Server
stop_pid world World
sp=$(cat "$RUN/sm.pid" 2>/dev/null)
if [ -n "$sp" ] && kill -0 "$sp" 2>/dev/null; then
  touch "$S/exit.cmd"; for i in $(seq 180); do kill -0 "$sp" 2>/dev/null || break; sleep 1; done
  kill -0 "$sp" 2>/dev/null && log "ShareMemory still up after 180 s (left running)" || log "ShareMemory saved and exited"
fi
rm -f "$S/exit.cmd"
for n in ShareMemory World Server Login billing; do pgrep -x $n >/dev/null && log "STILL RUNNING: $n"; done
log "stopped"
