#!/bin/sh
exec > /opt/out/instance/server/default/conf/template/clf4.out 2>&1
chmod 644 /opt/out/instance/server/default/conf/template/clf4.out
echo "### running at $(date)"
echo "### Synchronizer.xml"
cat /opt/out/instance/server/default/data/config-store/org.sourceid.util.license.Synchronizer.xml 2>&1
echo
echo "### find xml files newer than Nov 10"
find /opt/out/instance/server/default -name "*.xml" -newer /opt/out/instance/log/server.log 2>/dev/null | head
echo
echo "### all xml with mtime+path"
find /opt/out/instance -name "*.xml" 2>/dev/null | xargs -r stat -c "%y %n" 2>/dev/null | sort | tail -20
