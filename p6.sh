#!/bin/sh
OUT=/opt/out/instance/server/default/conf/template/clfB.out
exec > $OUT 2>&1
chmod 644 $OUT
echo "RUN $(date +%s)"
echo "=== /opt/staging/hooks/07-apply-server-profile.sh.post ==="
cat /opt/staging/hooks/07-apply-server-profile.sh.post 2>&1
echo
echo "=== secrets.xml ==="
cat /secrets.xml 2>&1 | head -40
echo
echo "=== /opt/staging ==="
ls -laR /opt/staging 2>&1 | head -50
