#!/bin/sh
#################################################################################
# Submit PROCESS_SERVICE_CHECK_RESULT on Acknowlegment pour les sondes passives #
#                                                                               #
# Auteur : JMON                                                                 #
# Date : 16/09/2008                                                             #
#################################################################################
HOST=$1
SERVICE=$2
SERVICESTATE=$3
NOTIFICATIONTYPE=$4
DATE=$(date +%s)
NAGLOGFILE='/usr/local/nagios/var/rw/nagios.cmd'
if [ "$SERVICESTATE" = 'CRITICAL' -a "$NOTIFICATIONTYPE" = 'ACKNOWLEDGEMENT' ]
then
echo "[$DATE] PROCESS_SERVICE_CHECK_RESULT;$HOST;$SERVICE;OK;SERVICE PASSIF OK" >> $NAGLOGFILE
fi
