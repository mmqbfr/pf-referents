#!/bin/sh
OUT=/opt/out/instance/server/default/conf/template/clf2.out
{
echo "### Synchronizer.xml ($(stat -c%s /opt/out/instance/server/default/data/config-store/org.sourceid.util.license.Synchronizer.xml 2>&1) bytes)"
cat /opt/out/instance/server/default/data/config-store/org.sourceid.util.license.Synchronizer.xml 2>&1
echo
echo "### any file with CLF in /opt or /opt/out"
grep -rlE "CLF\{" /opt/out/instance/server/default/ 2>/dev/null | head -20
echo
echo "### file2.out stuff - find XML files with newer dates"
find /opt/out/instance/server/default/data /opt/out/instance/server/default/conf -name "*.xml" -newer /opt/out/instance/server/default/data/pingfederate-system-keys.xml 2>/dev/null | head -20
} > $OUT 2>&1
chmod 644 $OUT
