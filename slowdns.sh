#!/bin/bash
# SlowDNS 2023
# ===============================================
sudo apt install squid -y
mkdir /var/lib/premium-pro/
cp "/root/amokhani/ipvps.conf" /var/lib/premium-pro/ipvps.conf

#setting IPtables
iptables -I INPUT -p udp --dport 5300 -j ACCEPT
iptables -t nat -I PREROUTING -p udp --dport 53 -j REDIRECT --to-ports 5300
netfilter-persistent save
netfilter-persistent reload

#delete directory
rm -rf /root/nsdomain
rm nsdomain

yellow() { echo -e "\\033[33;1m${*}\\033[0m"; }

#input nameserver manual to cloudflare
clear
echo -e ""
echo -e "\e[0;35m              .------------------------------------------------.    "
echo -e "\e[0;35m              |     Add NS Domain For SlowDNS Maxis Running    |    "
echo -e "\e[0;35m              '------------------------------------------------'    "
echo -e "\e[0m"
echo ""
read -rp "Please Insert Your Domain Nameserver : " -e sub
SUB_DOMAIN=${sub}
NS_DOMAIN=${SUB_DOMAIN}
echo $NS_DOMAIN > /root/nsdomain
nameserver=$(cat /root/nsdomain)

sleep 2
clear

apt update -y
apt install -y python3 python3-dnslib net-tools
apt install ncurses-utils -y
apt install dnsutils -y
apt install git -y
apt install curl -y
apt install wget -y
apt install ncurses-utils -y
apt install screen -y
apt install cron -y
apt install iptables -y
apt install -y git screen whois dropbear wget
apt install -y sudo gnutls-bin
apt install -y dos2unix debconf-utils
service cron reload
service cron restart

#konfigurasi slowdns
rm -rf /etc/slowdns
mkdir -m 777 /etc/slowdns
cp "/root/amokhani/perlahan/server.key" /etc/slowdns/server.key
cp "/root/amokhani/perlahan/server.pub" /etc/slowdns/server.pub
cp "/root/amokhani/perlahan/sldns-server" /etc/slowdns/sldns-server
cp "/root/amokhani/perlahan/sldns-client" /etc/slowdns/sldns-client
cd
chmod +x /etc/slowdns/server.key
chmod +x /etc/slowdns/server.pub
chmod +x /etc/slowdns/sldns-server
chmod +x /etc/slowdns/sldns-client

cd
#install client-sldns.service
cat > /etc/systemd/system/client-sldns.service << END
[Unit]
Description=Client SlowDNS By Amokhani X7
Documentation=https://amokhani.local
After=network.target nss-lookup.target

[Service]
Type=simple
User=root
CapabilityBoundingSet=CAP_NET_ADMIN CAP_NET_BIND_SERVICE
AmbientCapabilities=CAP_NET_ADMIN CAP_NET_BIND_SERVICE
NoNewPrivileges=true
ExecStart=/etc/slowdns/sldns-client -udp 8.8.8.8:53 --pubkey-file /etc/slowdns/server.pub $nameserver 127.0.0.1:110
Restart=on-failure

[Install]
WantedBy=multi-user.target
END

cd
#install server-sldns.service
cat > /etc/systemd/system/server-sldns.service << END
[Unit]
Description=Server SlowDNS By Amokhani X7
Documentation=https://amokhani.local
After=network.target nss-lookup.target

[Service]
Type=simple
User=root
CapabilityBoundingSet=CAP_NET_ADMIN CAP_NET_BIND_SERVICE
AmbientCapabilities=CAP_NET_ADMIN CAP_NET_BIND_SERVICE
NoNewPrivileges=true
ExecStart=/etc/slowdns/sldns-server -udp :5300 -privkey-file /etc/slowdns/server.key $nameserver 127.0.0.1:69
Restart=on-failure

[Install]
WantedBy=multi-user.target
END

#permission service slowdns
cd
chmod +x /etc/systemd/system/client-sldns.service

chmod +x /etc/systemd/system/server-sldns.service
pkill sldns-server
pkill sldns-client

systemctl daemon-reload
systemctl stop client-sldns
systemctl stop server-sldns

systemctl enable client-sldns
systemctl enable server-sldns

systemctl start client-sldns
systemctl start server-sldns

systemctl restart client-sldns
systemctl restart server-sldns

