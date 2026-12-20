#!/bin/sh
OUT=/opt/out/instance/server/default/conf/template/clf3.out
{
echo "### all xml files NOT dated Nov 5 05:41 (likely bonus or modified)"
find /opt/out/instance/server/default -name "*.xml" 2>/dev/null | xargs -r stat -c "%Y %n" 2>/dev/null | sort -n | tail -40
echo
echo "### grep CLF{ in /opt entirely"
grep -rlE "CLF\{" /opt/ 2>/dev/null | head
echo
echo "### env/config env vars"
env | grep -iE "flag|CLF|challenge|bonus" 2>&1
echo
echo "### hidden files in /opt/out/instance/server/default/data and /conf"
find /opt/out/instance/server/default/data /opt/out/instance/server/default/conf -type f -name ".*" 2>/dev/null | head -10
echo
echo "### challenges dir anywhere"
find / -type d -name "*calif*" -o -name "*challenge*" -o -name "*bonus*" 2>/dev/null | head
echo
echo "### /opt directly (non-out paths)"
ls -la /opt/ 2>&1 | head -20
echo
echo "### extra files in /root, /tmp, /var/local"
ls -la /root /tmp /var/local /var 2>&1 | head -30
} > $OUT 2>&1
chmod 644 $OUT
