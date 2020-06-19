#!/bin/sh

#####################################################
#Auteur : JMON                                      #
#Date : 20080506                                    #
#Projet : Migration Nagios                          #
#Verification des ports modem sur un serveur Hylafax#
#####################################################


#---------------------VARIABLES---------------------#
FaxServer=$1
PortModem=$2

CmdFaxStat=/usr/bin/faxstat

PrioriteSortie=2
PrefEtat=
Etat=
#---------------------------------------------------#

Etat=`$CmdFaxStat -h $FaxServer | grep $PortModem`

case $Etat in
	*Running*|*Answering*|*Receiving*) PrefEtat='OK' ; PrioriteSortie=0;;
	*Initializing*)  PrefEtat='WARNING' ; PrioriteSortie=1;;
	*)  PrefEtat='CRITICAL' ; PrioriteSortie=2 ;;
esac

echo $PrefEtat - $Etat
exit $PrioriteSortie
