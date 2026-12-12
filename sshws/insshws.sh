#!/usr/bin/env bash
set -Eeuo pipefail

ROOT_DIR="/root/amokhani"
PYTHON="/usr/bin/python3"

if [[ "${EUID}" -ne 0 ]]; then
  echo "Run this installer as root." >&2
  exit 1
fi
command -v "$PYTHON" >/dev/null 2>&1 || { echo "Python 3 is missing. Install python3 first." >&2; exit 1; }
for f in sshws/dropbear-ws.py sshws/ws-stunnel sshws/service-wsdropbear sshws/ws-stunnel.service; do
  [[ -s "$ROOT_DIR/$f" ]] || { echo "Required file missing: $ROOT_DIR/$f" >&2; exit 1; }
done

install -m 0755 "$ROOT_DIR/sshws/dropbear-ws.py" /usr/local/bin/ws-dropbear
install -m 0755 "$ROOT_DIR/sshws/ws-stunnel" /usr/local/bin/ws-stunnel
install -m 0644 "$ROOT_DIR/sshws/service-wsdropbear" /etc/systemd/system/ws-dropbear.service
install -m 0644 "$ROOT_DIR/sshws/ws-stunnel.service" /etc/systemd/system/ws-stunnel.service

systemd-analyze verify /etc/systemd/system/ws-dropbear.service /etc/systemd/system/ws-stunnel.service
systemctl daemon-reload
systemctl enable ws-dropbear.service ws-stunnel.service
systemctl restart ws-dropbear.service ws-stunnel.service
systemctl --no-pager --full status ws-dropbear.service ws-stunnel.service || true
