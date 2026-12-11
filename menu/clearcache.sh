#!/bin/bash
MYIP=$(wget -qO- ipinfo.io/ip);
echo "Checking VPS"
clear
echo ""
echo -e "[ \033[32mSTART\033[0m ] Clear RAM Cache"
echo 1 > /proc/sys/vm/drop_caches
sleep 3
echo -e "[ \033[32mDONE\033[0m ] Cache Cleared"
echo ""
echo "Back to menu in 2 sec "
sleep 2
menu

