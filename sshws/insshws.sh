#!/bin/bash
#installer Websocket Tunneling 

cd

#Install Script Websocket-SSH Python
cp "/root/amokhani/sshws/dropbear-ws.py" /usr/local/bin/ws-dropbear
cp "/root/amokhani/sshws/ws-stunnel" /usr/local/bin/ws-stunnel

#izin permision
chmod +x /usr/local/bin/ws-dropbear
chmod +x /usr/local/bin/ws-stunnel

#System Dropbear Websocket-SSH Python
cp "/root/amokhani/sshws/service-wsdropbear" /etc/systemd/system/ws-dropbear.service && chmod +x /etc/systemd/system/ws-dropbear.service

#System SSL/TLS Websocket-SSH Python
cp "/root/amokhani/sshws/ws-stunnel.service" /etc/systemd/system/ws-stunnel.service && chmod +x /etc/systemd/system/ws-stunnel.service

#restart service
systemctl daemon-reload
systemctl enable ws-dropbear.service
systemctl start ws-dropbear.service
systemctl restart ws-dropbear.service
systemctl enable ws-stunnel.service
systemctl start ws-stunnel.service
systemctl restart ws-stunnel.service
