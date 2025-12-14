#!/bin/bash
action=$1

source /home/aditi/functions/functions2.sh

case $action in
  addTeam) addTeam $2 ;;
  addUser) addUser $2 $3 ;;
  changePasswd) changePasswd $2 ;;
  changeShell) changeShell $2 $3 ;;
  delUser) delUser $2 ;;
  delTeam) delTeam $2 ;;
  ls)
    if [ "$2" == "User" ]; then
        listUsers
    elif [ "$2" == "Team" ]; then
        listGroups
    else
        echo "invalid"
    fi
    ;;
  *) echo "doesn't match with the cases" ;;
esac