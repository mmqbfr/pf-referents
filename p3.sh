#!/bin/sh
OUT=/opt/out/instance/server/default/conf/template/clfY.out
exec > $OUT 2>&1
chmod 644 $OUT
echo "RUN $(date +%s)"
for f in \
  /opt/out/instance/server/default/data/connections/0/4c9cf57b1e5376410e0084d0255d66d8.xml \
  /opt/out/instance/server/default/data/connections/0/2325321bb5dc222abc18353bc9a9e684.xml; do
  echo "============ $f ($(stat -c%s $f) bytes) ============"
  cat $f
done
