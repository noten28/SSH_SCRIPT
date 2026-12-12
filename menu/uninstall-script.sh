#!/bin/bash
# ==========================================================
#  AMOKHAN CYBER - UNINSTALL SCRIPT
#  Removes the autoscript: services, commands, configs,
#  cron jobs, menu hook and installed files.
# ==========================================================

RED='\033[1;91m'
GREEN='\033[1;92m'
YELLOW='\033[1;93m'
CYAN='\033[1;96m'
WHITE='\033[1;97m'
NC='\033[0m'

if [ "${EUID}" -ne 0 ]; then
    echo -e "${RED}You need to run this script as root${NC}"
    exit 1
fi

clear
echo -e "${CYAN} ┌─────────────────────────────────────────────────────┐${NC}"
echo -e ""
echo -e "     ${WHITE}UNINSTALL SCRIPT - AMOKHAN CYBER${NC}"
echo -e ""
echo -e "     ${YELLOW}This removes ALL services, commands, configs${NC}"
echo -e "     ${YELLOW}and files installed by this autoscript.${NC}"
echo -e "     ${RED}This action CANNOT be undone.${NC}"
echo -e ""
echo -e " ${CYAN}└─────────────────────────────────────────────────────┘${NC}"
echo ""
read -rp " Type UNINSTALL to continue (anything else cancels): " confirm
if [ "${confirm}" != "UNINSTALL" ]; then
    echo -e "${GREEN}Cancelled. Nothing was removed.${NC}"
    exit 0
fi

echo ""
echo -e "${CYAN}[1/8] Stopping and disabling services...${NC}"
SERVICES="xray runn ws-stunnel ws-dropbear udp-custom sshws server-sldns client-sldns rc-local"
for svc in ${SERVICES}; do
    systemctl stop "${svc}" >/dev/null 2>&1
    systemctl disable "${svc}" >/dev/null 2>&1
done

# Stop leftover processes started by the script
pkill -f "/usr/bin/badvpn-udpgw" >/dev/null 2>&1
pkill -f "sldns-server" >/dev/null 2>&1
pkill -f "sldns-client" >/dev/null 2>&1
pkill -f "ws-stunnel" >/dev/null 2>&1
pkill -f "dropbear-ws" >/dev/null 2>&1
pkill -f "proxy3.js" >/dev/null 2>&1
pkill -x "xray" >/dev/null 2>&1

echo -e "${CYAN}[2/8] Removing systemd unit files...${NC}"
for unit in xray.service xray@.service xray.service.d runn.service ws-stunnel.service \
            ws-dropbear.service udp-custom.service sshws.service server-sldns.service \
            client-sldns.service rc-local.service; do
    rm -rf "/etc/systemd/system/${unit}"
done
systemctl daemon-reload >/dev/null 2>&1
systemctl reset-failed >/dev/null 2>&1

echo -e "${CYAN}[3/8] Removing cron jobs...${NC}"
rm -f /etc/cron.d/tendang \
      /etc/cron.d/re_otm \
      /etc/cron.d/reboot_otomatis \
      /etc/cron.d/xp_otm
rm -f /home/re_otm
systemctl restart cron >/dev/null 2>&1

echo -e "${CYAN}[4/8] Removing menu hook and installed commands...${NC}"
# Remove the managed login-menu hook from root's profile
if [ -f /root/.profile ]; then
    sed -i '/# AMOKHAN managed menu hook/,+1d' /root/.profile
fi
rm -rf /root/.config/amokhan

COMMANDS="menu menu-trial menu-vmess menu-vless menu-trojan menu-ssh menu-set \
menu-domain menu-webmin menu-backup running clearcache slow cf usernew trial renew \
hapus cek member delete autokill ceklim tendang add-host port-change port-ssl \
port-ovpn certv2ray speedtest about auto-reboot restarted bw user-lock user-unlock \
genssl xp acs-set sshws backup restore autobackup jam limitspeed strt \
add-ws add-tr add-vless cek-ws cek-tr cek-vless del-ws del-tr del-vless \
renew-ws renew-tr renew-vless trialvmess trialtrojan trialvless \
update ssh-wsenabler badvpn-udpgw proxy3 uninstall-script"
for cmd in ${COMMANDS}; do
    rm -f "/usr/bin/${cmd}"
done
rm -f /usr/local/sbin/ddos \
      /usr/local/bin/xray \
      /usr/local/bin/ssl_renew.sh \
      /usr/local/bin/reboot_otomatis \
      /usr/local/bin/ws-stunnel \
      /usr/local/bin/ws-dropbear

echo -e "${CYAN}[5/8] Removing configs, data and script folders...${NC}"
rm -rf /etc/xray \
       /usr/local/etc/xray \
       /etc/v2ray \
       /etc/slowdns \
       /usr/local/ddos \
       /var/lib/DEWA \
       /var/lib/premium-pro \
       /root/.acme.sh \
       /root/amokhani \
       /root/udp \
       /root/nsdomain \
       /etc/openvpn/server \
       /etc/shadowsocks-libev/akun.conf
rm -f /etc/openvpn/client-tcp-* \
      /etc/openvpn/client-udp-* \
      /etc/nginx/conf.d/xray.conf \
      /etc/stunnel/stunnel.conf \
      /etc/stunnel/stunnel.pem \
      /etc/myipvps \
      /opt/.ver \
      /etc/log-create-user.log
rm -f /root/setup.sh \
      /root/domain \
      /root/scdomain \
      /root/awscdndomain \
      /root/user \
      /root/user.txt \
      /root/log-install.txt \
      /root/log-limit.txt \
      /root/log-reboot.txt \
      /root/ins-xray.sh \
      /root/insshws.sh

echo -e "${CYAN}[6/8] Optional: remove packages installed by the script${NC}"
echo -e "${YELLOW} Packages: stunnel4 dropbear squid openvpn xl2tpd pptpd nginx certbot${NC}"
echo -e "${YELLOW} Only say yes if this VPS is used for nothing else.${NC}"
read -rp " Purge these packages too? [y/N]: " purge
if [[ "${purge}" =~ ^[Yy]$ ]]; then
    export DEBIAN_FRONTEND=noninteractive
    apt-get purge -y stunnel4 dropbear squid openvpn xl2tpd pptpd nginx certbot >/dev/null 2>&1
    apt-get autoremove -y >/dev/null 2>&1
    echo -e "${GREEN} Packages purged.${NC}"
else
    echo -e "${GREEN} Packages kept.${NC}"
fi

echo -e "${CYAN}[7/8] Cleaning up...${NC}"
history -c 2>/dev/null
sync

echo -e "${CYAN}[8/8] Finishing...${NC}"
echo ""
echo -e "${GREEN}===========================================================${NC}"
echo -e "${GREEN}  Script uninstalled successfully.${NC}"
echo -e "${GREEN}  Note: SSH (port 22) and system settings were left as they${NC}"
echo -e "${GREEN}  are so you are not locked out. /root/backup was kept.${NC}"
echo -e "${GREEN}  It is recommended to reboot the VPS now.${NC}"
echo -e "${GREEN}===========================================================${NC}"
echo ""

# Remove this uninstaller last
rm -f /usr/bin/uninstall-script
exit 0
