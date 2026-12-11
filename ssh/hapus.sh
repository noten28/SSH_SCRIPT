#!/bin/bash
dateFromServer=$(curl -v --insecure --silent https://google.com/ 2>&1 | grep Date | sed -e 's/< Date: //')
biji=`date +"%Y-%m-%d" -d "$dateFromServer"`
#########################
clear
echo -e "\e[33m━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\033[0m"
echo -e "\E[40;1;37m               DELETE USER                \E[0m"
echo -e "\e[33m━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\033[0m"  
echo ""
read -p "Username SSH to Delete : " Username

if getent passwd $Username > /dev/null 2>&1; then
        userdel $Username > /dev/null 2>&1
        echo -e "User $Username was removed."
else
        echo -e "Failure: User $Username does not exist."
fi

read -n 1 -s -r -p "Press any key to back on menu"

menu

