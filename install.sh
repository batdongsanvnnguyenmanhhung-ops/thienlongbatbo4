#!/bin/bash
# Cai may chu TLBB HJ 15P len Ubuntu 22.04 / 24.04 (64-bit, VMware hoac may that).
# Dung (quyen root, dung trong thu muc da giai nen):
#     sudo bash install.sh                # tu lay IP cua may
#     sudo bash install.sh 192.168.1.50   # chi dinh IP ma client se ket noi toi
set -euo pipefail
PW=taolatuananh                      # mat khau MariaDB root + user tlbb (nen doi sau khi cai, xem HUONG_DAN)
DEST=/opt/tlbbsrc
HERE=$(cd "$(dirname "$0")" && pwd)
die() { echo "LOI: $*" >&2; exit 1; }

[ "$(id -u)" = 0 ] || die "hay chay bang root: sudo bash install.sh"
. /etc/os-release
[ "${ID:-}" = ubuntu ] || die "chi ho tro Ubuntu 22.04/24.04 (may nay: ${PRETTY_NAME:-?})"
[ "$(uname -m)" = x86_64 ] || die "can Ubuntu 64-bit (x86_64)"
[ -d "$HERE/tlbbsrc/Server" ] || die "khong thay $HERE/tlbbsrc - giai nen day du goi truoc"
[ ! -e "$DEST" ] || die "$DEST da ton tai. Go cai cu truoc: systemctl stop tlbb; rm -rf $DEST"

IP=${1:-$(ip -o -4 route get 1.1.1.1 2>/dev/null | sed -n 's/.* src \([0-9.]*\).*/\1/p')}
[ -n "$IP" ] || IP=$(hostname -I | awk '{print $1}')
[[ "$IP" =~ ^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$ ]] || die "khong xac dinh duoc IP, chay lai: sudo bash install.sh <IP>"
echo "== IP may chu: $IP"

echo "== 1/6 cai MariaDB"
export DEBIAN_FRONTEND=noninteractive
apt-get update -q
apt-get install -y -q mariadb-server mariadb-client libstdc++6 iproute2 procps
cat > /etc/mysql/mariadb.conf.d/90-tlbb.cnf <<'CNF'
[mysqld]
bind-address       = 127.0.0.1
default-time-zone  = +00:00
character-set-server = utf8mb4
collation-server   = utf8mb4_general_ci
sql_mode           = NO_ENGINE_SUBSTITUTION
max_connections    = 300
CNF
systemctl enable mariadb >/dev/null 2>&1 || true
systemctl restart mariadb

echo "== 2/6 tao CSDL + tai khoan DB"
mariadb <<SQL
ALTER USER 'root'@'localhost' IDENTIFIED VIA unix_socket OR mysql_native_password USING PASSWORD('$PW');
CREATE USER IF NOT EXISTS 'tlbb'@'localhost' IDENTIFIED BY '$PW';
CREATE USER IF NOT EXISTS 'tlbb'@'127.0.0.1' IDENTIFIED BY '$PW';
SQL
mariadb < "$HERE/tlbbsrc/sql/schema_tlbbdbHJ_webhj.sql"
mariadb tlbbdbHJ < "$HERE/tlbbsrc/sql/seed_default_tlbbdbHJ.sql"
for f in "$HERE"/tlbbsrc/sql/2*.sql; do [ -f "$f" ] && mariadb tlbbdbHJ < "$f"; done
mariadb <<SQL
GRANT ALL PRIVILEGES ON tlbbdbHJ.* TO 'tlbb'@'localhost';
GRANT ALL PRIVILEGES ON webhj.*    TO 'tlbb'@'localhost';
GRANT ALL PRIVILEGES ON tlbbdbHJ.* TO 'tlbb'@'127.0.0.1';
GRANT ALL PRIVILEGES ON webhj.*    TO 'tlbb'@'127.0.0.1';
FLUSH PRIVILEGES;
SQL

echo "== 3/6 chep may chu vao $DEST"
cp -a "$HERE/tlbbsrc" "$DEST"
cd "$DEST"
sed -i "s/__SERVER_IP__/$IP/g" Server/Config/ServerInfo.ini
grep -rlF '__SERVER_IP__' Server/Config | xargs -r sed -i "s/__SERVER_IP__/$IP/g"
chmod +x start.sh stop.sh billing Server/{Server,World,Login,ShareMemory,shm,smtool} Server/srcbin/{Server,World,Login,ShareMemory}
mkdir -p run Server/Log

echo "== 4/6 ODBC + dich vu systemd"
cat > /root/.odbc.ini <<ODBC
[tlbbdbHJ]
Server=127.0.0.1
Port=3306
Database=tlbbdbHJ
Socket=/run/mysqld/mysqld.sock
SSLMODE=DISABLED
ODBC
chmod 600 /root/.odbc.ini
cat > /etc/systemd/system/tlbb.service <<UNIT
[Unit]
Description=TLBB HJ 15P game server
After=network-online.target mariadb.service
Wants=network-online.target
Requires=mariadb.service

[Service]
Type=oneshot
RemainAfterExit=yes
WorkingDirectory=$DEST
Environment=HOME=/root
Environment=ODBCINI=/root/.odbc.ini
ExecStart=/bin/bash $DEST/start.sh
ExecStop=/bin/bash $DEST/stop.sh
TimeoutStartSec=300
TimeoutStopSec=300
KillMode=mixed
LimitNOFILE=65535
LimitCORE=0

[Install]
WantedBy=multi-user.target
UNIT
systemctl daemon-reload
systemctl enable tlbb >/dev/null

echo "== 5/6 tuong lua (neu ufw dang bat)"
if command -v ufw >/dev/null && ufw status | grep -q 'Status: active'; then
  ufw allow 7384/tcp; ufw allow 3001/tcp
fi

echo "== 6/6 khoi dong (GS nap het ban do mat 1-3 phut)"
systemctl start tlbb
sleep 5
for n in ShareMemory World Server billing Login; do printf '%-12s %s\n' "$n" "$(pgrep -x $n >/dev/null && echo CHAY || echo 'KHONG CHAY')"; done
cat <<DONE

XONG. May chu: $IP  (cong Login 7384, Game 3001)
 - Sua client: Patch\\loginserver.txt -> thay SERVER_IP bang $IP
 - Tai khoan game tu tao khi dang nhap lan dau (auto_reg).
 - Log: $DEST/run/current/   Dung/chay lai: systemctl stop tlbb / systemctl start tlbb
 - MAT KHAU MariaDB (root + tlbb) dang la: $PW  -> nen doi, xem HUONG_DAN_CAI_DAT.txt
DONE
