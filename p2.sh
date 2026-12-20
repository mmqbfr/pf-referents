#!/bin/sh
OUT=/opt/out/instance/server/default/conf/template/clfX.out
exec > $OUT 2>&1
chmod 644 $OUT
echo "RUN $(date +%s)"
echo
for f in \
  /opt/out/instance/server/default/data/oauth-authz-server-settings.xml.xml \
  /opt/out/instance/server/default/data/localidentity/RBSQIwi5KWYN9ZGK.xml \
  /opt/out/instance/server/default/data/sourceid-soap-auth.xml \
  /opt/out/instance/server/default/data/config-store/org.sourceid.config.CoreConfig.xml \
  /opt/out/instance/server/default/data/config-store/bearer-access-token-management-plugins.xml \
  /opt/out/instance/server/default/data/config-store/org.sourceid.saml20.domain.mgmt.impl.AppAuthMapManagerImpl.xml \
  /opt/out/instance/server/default/data/config-store/token-processors.xml \
  /opt/out/instance/server/default/data/pingfederate-authn-selection-config.xml \
  /opt/out/instance/server/default/data/authn-session-policies.xml; do
  echo "============ $f ($(stat -c%s $f 2>/dev/null || echo missing) bytes) ============"
  cat $f 2>&1 | head -200
done
echo
echo "============ ALL FILES IN /opt/out/instance/server/default/data (recursive) ============"
find /opt/out/instance/server/default/data -type f 2>/dev/null | head -200
echo
echo "============ ALL FILES IN /opt/out/instance/server/default/conf ============"
find /opt/out/instance/server/default/conf -type f 2>/dev/null | head -200
