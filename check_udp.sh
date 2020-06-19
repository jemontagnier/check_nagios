#!/bin/sh
#################################################################################
# Verification port UDP par Nmap						#
#                                                                               #
# Auteur : JMON                                                                 #
# Date : 13/02/2009                                                             #
#################################################################################


HOST=$1
PORT=$2
COMMAND=$(sudo nmap -sU -p $PORT $HOST | grep $PORT)

if [ -z "$COMMAND" ]
	then
	echo "CRITICAL - Le port UDP $PORT ne repond pas"
	exit 2
else
	echo "OK - Le port UDP $PORT est ouvert"
	exit 0
fi


