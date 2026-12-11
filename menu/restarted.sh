#!/bin/bash
MYIP=$(wget -qO- ipinfo.io/ip);
echo "Checking VPS"

###########- COLOR CODE -##############
RED="\033[0;31m" 
BIBlack='\033[1;90m'      # Black
BIRed='\033[1;91m'        # Red
BIGreen='\033[1;92m'      # Green
BIYellow='\033[1;93m'     # Yellow
BIBlue='\033[1;94m'       # Blue
BIPurple='\033[1;95m'     # Purple
BICyan='\033[1;96m'       # Cyan
BIWhite='\033[1;97m'      # White
UWhite='\033[4;37m'       # White
On_IPurple='\033[0;105m'  #
On_IRed='\033[0;101m'
IBlack='\033[0;90m'       # Black
IRed='\033[0;91m'         # Red
IGreen='\033[0;92m'       # Green
IYellow='\033[0;93m'      # Yellow
IBlue='\033[0;94m'        # Blue
IPurple='\033[0;95m'      # Purple
ICyan='\033[0;96m'        # Cyan
IWhite='\033[0;97m'       # White
NC='\e[0m'

green() { echo -e "\\033[32;1m${*}\\033[0m"; }
red() { echo -e "\\033[31;1m${*}\\033[0m"; }

# // Exporting Language to UTF-8
export LANG='en_US.UTF-8'
export LANGUAGE='en_US.UTF-8'

# // Export Color & Information
export RED='\033[0;31m'
export GREEN='\033[0;32m'
export YELLOW='\033[0;33m'
export BLUE='\033[0;34m'
export PURPLE='\033[0;35m'
export CYAN='\033[0;36m'
export LIGHT='\033[0;37m'
export NC='\033[0m'

clear
echo -e "${BICyan} ┌─────────────────────────────────────────────────────┐${NC}"
echo -e ""
echo -e "     ${BIWhite}${UWhite}RESTART VPN SERVICES MENU BY AMOKHAN CYBER${NC}"
echo -e ""
echo -e "     ${BICyan}[${BIWhite}01${BICyan}] Restart All Services"
echo -e ""
echo -e " ${BICyan}└─────────────────────────────────────────────────────┘${NC}"
echo -e ""
echo -e "     ${YELLOW}[${BIWhite}00${YELLOW}] Main Menu"
echo ""
read -p " Select menu : " Restarted
echo -e ""
sleep 1
clear
case $Restarted in
                1)
                clear
                echo -e "${BICyan} ┌─────────────────────────────────────────────────────┐${NC}"
                echo -e ""
                echo -e "     ${BIWhite}${UWhite}RESTART VPN SERVICES NOW BY AMOKHAN CYBER${NC}"
                echo -e ""
                echo -e "${BICyan} └─────────────────────────────────────────────────────┘${NC}"
                echo -e "${BICyan} ┌─────────────────────────────────────────────────────┐${NC}"
                echo -e ""
                echo -e "[ \033[32mINFO\033[0m ] Restart Begin"
                sleep 1
                /etc/init.d/ssh restart
                /etc/init.d/dropbear restart
                /etc/init.d/stunnel4 restart
                /etc/init.d/openvpn restart
                /etc/init.d/fail2ban restart
                /etc/init.d/cron restart
                /etc/init.d/nginx restart
                /etc/init.d/squid restart
                echo -e "[ \033[32mok\033[0m ] Restarting Xray Service (via systemctl) "
                sleep 0.5
                systemctl restart xray
                systemctl restart xray.service
                echo -e "[ \033[32mok\033[0m ] Restarting Badvpn Service (via systemctl) "
                sleep 0.5
                screen -dmS badvpn badvpn-udpgw --listen-addr 127.0.0.1:7300 --max-clients 500
                sleep 0.5
                echo -e "[ \033[32mok\033[0m ] Restarting Websocket Service (via systemctl) "
                sleep 0.5
                systemctl restart ws-dropbear.service
                systemctl restart ws-stunnel.service
                sleep 0.5
                echo -e "[ \033[32mINFO\033[0m ] ALL Service Restarted"
                echo ""
                echo -e "${BICyan} └─────────────────────────────────────────────────────┘${NC}"
                echo ""
                read -n 1 -s -r -p "Press any key to back on system menu"
                restarted
                ;;                                                                         
                0)
                menu
                exit
                ;;
                x)
                clear
                exit
                ;;
                *) echo -e "" ; echo "Invalid option" ; sleep 1 ; restarted ;;               
        esac

