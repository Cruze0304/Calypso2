#!/bin/sh

GAME_PATH=/usr/home/source/server/bin

echo -e "\033[32m  
Was moechtest du tun? \n 
(1)	Server/Channel starten
(2)	Server/Channel schliessen
(3)	Logs loeschen
(4)	Quests reloaden
(5)	Compilen
(6)	Nichts
\033[0m"

read anzahl
case $anzahl in 

1*)
		cd $GAME_PATH/db && ./db &
		sleep 2
		cd $GAME_PATH/channel1/ && ./game &
		sleep 2
		cd $GAME_PATH/auth  && ./game &
		sleep 2
		cd ..		
;;

2*)
killall -1 db game
echo -e "\033[31m Der Server wurde heruntergefahren.\033[0m"
cd ..
;;

3*)
echo -e "\033[31m Loesche Logs...\033[0m"

rm -rvf $GAME_PATH/logs/*/*
touch $GAME_PATH/logs/auth/.keep
touch $GAME_PATH/logs/db/.keep
touch $GAME_PATH/logs/channel1/.keep

find $GAME_PATH -name "syserr" -type f -delete
find $GAME_PATH -name "syslog" -type f -delete
find $GAME_PATH -name "stdout" -type f -delete
find $GAME_PATH -name "mob_data.txt" -type f -delete
find $GAME_PATH -name "p2p_packet_info.txt" -type f -delete
find $GAME_PATH -name "packet_info.txt" -type f -delete
find $GAME_PATH -name "pid" -type f -delete
find $GAME_PATH -name "PTS" -type f -delete
find $GAME_PATH -name "ver.txt" -type f -delete
find $GAME_PATH -name "VERSION.txt" -type f -delete
find $GAME_PATH -name "mob_count" -type f -delete
find $GAME_PATH -name "game.core" -type f -delete
find $GAME_PATH -name "db.core" -type f -delete
cd ..
echo -e "\033[31m Geloescht!\033[0m"
;;

4*)
cd $GAME_PATH/share/quest && python make.py
cd ..
;;

5*)
cd /usr/home/source/server && sh build.sh
cd ..
;;

6*)
cd ..
;;
esac
