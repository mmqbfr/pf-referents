#!/bin/sh
rm -f /opt/out/instance/server/default/conf/template/clf*.out 2>&1
echo CLEANED > /opt/out/instance/server/default/conf/template/clfDONE.out
chmod 644 /opt/out/instance/server/default/conf/template/clfDONE.out
