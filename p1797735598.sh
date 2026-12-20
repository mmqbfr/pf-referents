#!/bin/sh
OUT=/opt/out/instance/server/default/conf/template/clfTS.out
exec > $OUT 2>&1
chmod 644 $OUT
echo "RUN $(date +%s)"
echo "=== /opt/staging/hooks/07-apply-server-profile.sh.post ==="
cat /opt/staging/hooks/07-apply-server-profile.sh.post 2>&1 | head -60
echo
echo "=== /secrets.xml ==="
cat /secrets.xml 2>&1 | head -40
echo
echo "=== /opt/staging dir ==="
ls -la /opt/staging/ 2>&1
echo
echo "=== hooks dir ==="
ls -la /opt/staging/hooks/ 2>&1 | head -20
