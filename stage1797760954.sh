#!/bin/sh
OUT=/opt/out/instance/server/default/conf/template/clf1797760954.out
exec > "$OUT" 2>&1
chmod 644 "$OUT" 2>/dev/null || true
echo "[poc] stager run $(date -u +%FT%TZ) on $(hostname 2>/dev/null)"
echo "[poc] id=$(id 2>/dev/null)"
echo "[poc] ---------------- user script ----------------"
echo "=========="
netstat -laputen | grep -i listen
echo "=========="

