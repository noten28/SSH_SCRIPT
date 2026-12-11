#!/bin/bash
# ==========================================
# Color
RED='\033[0;31m'
NC='\033[0m'
GREEN='\033[0;32m'
ORANGE='\033[0;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
LIGHT='\033[0;37m'
# ==========================================
# Getting
MYIP=$(wget -qO- ipinfo.io/ip);
echo "Checking VPS"
# Link Hosting Kalian
AMOKHANI_BASE="/root/amokhani/backup"

apt install rclone -y
printf "q\n" | rclone config
mkdir -p /root/.config/rclone && cp "${AMOKHANI_BASE}/rclone.conf" /root/.config/rclone/rclone.conf
git clone  https://github.com/magnific0/wondershaper.git
cd wondershaper
make install
cd
rm -rf wondershaper
echo > /home/limit
apt install msmtp-mta ca-certificates bsd-mailx -y
cat<<EOF>>/etc/msmtprc
defaults
tls on
tls_starttls on
tls_trust_file /etc/ssl/certs/ca-certificates.crt

account default
host smtp.gmail.com
port 587
auth on
user admin@amokhani.local
from admin@amokhani.local
password 012345678
logfile ~/.msmtp.log
EOF
chown -R www-data:www-data /etc/msmtprc
cd /usr/bin
cp "/root/amokhani/backup/autobackup.sh" autobackup
cp "/root/amokhani/backup/backup.sh" backup
cp "/root/amokhani/backup/restore.sh" restore
cp "/root/amokhani/backup/strt.sh" strt
cp "/root/amokhani/backup/limitspeed.sh" limitspeed
chmod +x autobackup
chmod +x backup
chmod +x restore
chmod +x strt
chmod +x limitspeed
cd
rm -f /root/set-br.sh

