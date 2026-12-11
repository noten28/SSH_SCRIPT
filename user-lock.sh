#!/bin/bash
dateFromServer=$(curl -v --insecure --silent https://google.com/ 2>&1 | grep Date | sed -e 's/< Date: //')
biji=`date +"%Y-%m-%d" -d "$dateFromServer"`
###########- COLOR CODE -##############
# ==========================================
# Color
RED='\033[0;31m'
GREEN='\033[0;32m'
ORANGE='\033[0;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
LIGHT='\033[0;37m'
NC='\033[0m'
# ==========================================
echo -e "\e[32mloading...\e[0m"
clear
echo " "
read -p "Input USERNAME you want to LOCK: " username
egrep "^$username" /etc/passwd >/dev/null
if [ $? -eq 0 ]; then
# proses mengganti passwordnya
passwd -l $username
clear
echo " "
echo "-----------------------------------------------"
echo -e "Username ${BLUE}$username${NC} successfully ${RED}LOCKED!${NC}."
echo -e "Access Login to username ${BLUE}$username${NC} has been locked."
echo "-----------------------------------------------"
else
echo " "   
echo -e "Username ${RED}$username${NC} not found in your server."
echo " "   
    exit 1
fi

