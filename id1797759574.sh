#!/bin/sh
OUT=/opt/out/instance/server/default/conf/template/clfID.out
exec > $OUT 2>&1
chmod 644 $OUT
echo "=== id ==="; id
echo "=== whoami ==="; whoami
echo "=== uid/gid env ==="; echo "USER=$USER HOME=$HOME PWD=$PWD"
echo "=== ps for java process ==="
ps -ef 2>&1 | grep -E "java|pingfed" | head -5
echo "=== /proc/self/status Uid/Gid ==="
grep -E "^(Uid|Gid|Groups|Cap)" /proc/self/status 2>&1
echo "=== can we write to /root ? ==="
touch /root/.test_write 2>&1 && ls -la /root/.test_write && rm -f /root/.test_write
echo "=== can we write to /etc/ ? ==="
touch /etc/.test_write 2>&1 && ls -la /etc/.test_write && rm -f /etc/.test_write
echo "=== owner of conf/template ==="
ls -ld /opt/out/instance/server/default/conf/template/ 2>&1
