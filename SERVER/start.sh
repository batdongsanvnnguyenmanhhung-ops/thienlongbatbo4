#!/bin/bash
# Start the tlbb_src game (order of the original run.sh: ShareMemory, World, Server, billing, Login).
# Logs + PIDs in <game>/run/<ts>/ (run/current = latest).
set -u
ROOT=$(cd "$(dirname "$0")" && pwd)
S=$ROOT/Server
B=$ROOT   # billing + config.yaml live at the game root (same layout as the original pack)
RUN=$ROOT/run/$(date +%Y%m%d-%H%M%S)
port_busy() { ss -ltn "( sport = :$1 )" | grep -q LISTEN; }
# checks BEFORE creating the run dir: a refused start must not move run/current (stop.sh reads its PIDs)
for n in ShareMemory World Server Login billing; do pgrep -x $n >/dev/null && { echo "[game] $n already running - abort (stop.sh first)"; exit 1; }; done
mkdir -p "$RUN"; ln -sfn "$RUN" "$ROOT/run/current"
log() { echo "[game $(date +%H:%M:%S)] $*" | tee -a "$RUN/run.log"; }
ulimit -n 65535; ulimit -c unlimited
cd "$S" || exit 1
rm -f exit.cmd quitserver.cmd
./shm clear > "$RUN/shm_clear.out" 2>&1
setsid ./ShareMemory > "$RUN/ShareMemory.out" 2>&1 < /dev/null & echo $! > "$RUN/sm.pid"; log "ShareMemory pid $(cat $RUN/sm.pid)"; sleep 10
kill -0 $(cat "$RUN/sm.pid") 2>/dev/null || { log "ShareMemory died (see $RUN/ShareMemory.out, $S/Log)"; exit 1; }
setsid ./World > "$RUN/World.out" 2>&1 < /dev/null & echo $! > "$RUN/world.pid"; log "World pid $(cat $RUN/world.pid)"
sleep 3
setsid ./Server > "$RUN/Server.out" 2>&1 < /dev/null & echo $! > "$RUN/server.pid"; log "Server pid $(cat $RUN/server.pid) (loading)"
for i in $(seq 120); do grep -aq 'ConnectWorldServer( ) Current ServerID.*OK' "$RUN/Server.out" && break; kill -0 $(cat "$RUN/server.pid") 2>/dev/null || break; sleep 1; done
log "GS->World: $(grep -a -c 'ConnectWorldServer( ) Current ServerID.*OK' "$RUN/Server.out") OK line(s)"
( cd "$B" && exec setsid ./billing ) > "$RUN/billing.out" 2>&1 < /dev/null & echo $! > "$RUN/billing.pid"; sleep 3
setsid ./Login > "$RUN/Login.out" 2>&1 < /dev/null & echo $! > "$RUN/login.pid"; sleep 3
for n in ShareMemory World Server billing Login; do printf '%s=%s ' $n "$(pgrep -x $n | head -1)"; done | tee -a "$RUN/run.log"; echo
ss -ltn | grep -E "LISTEN" | awk '{print $4}' | tr '\n' ' ' | tee -a "$RUN/run.log"; echo
log "READY. Logs: $RUN"
