#! /bin/bash

# assegnazione della directory di lavoro
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# assegnazione della città
city=Casablanca

# file con informazioni sul meteo di Casablanca, ?T scarica da wttr in bianco e nero
curl -s "https://wttr.in/$city?T" > $SCRIPT_DIR/weather_report

# estrazione temperatura corrente dal file weather_report e assegnazione alla variabile obs_temp
obs_temp=$(grep -m1 '°.' $SCRIPT_DIR/weather_report | grep -Eo -e '[+-]?[0-9]{1,2}' | head -1)
echo "la temperatura corrente di $city è $obs_temp! "

# estrazione temperatura noon del giorno dopo dal file weather_report e assegnazione alla variabile fc_temp
fc_temp=$(head -23 $SCRIPT_DIR/weather_report | tail -1 | grep '°.' | cut -d 'C' -f2 | grep -Eo -e '[+-]?[0-9]{1,2}' | head -1)
echo "la temperatura prevista per domani a mezzogiorno di $city è $fc_temp !"

# impostazione ora fuso orario Casablanca
day=$(TZ='Africa/Casablanca' date +%d)
month=$(TZ='Africa/Casablanca' date +%m)
year=$(TZ='Africa/Casablanca' date +%y)

# stampiamo data locale di Casablanca
echo "la data locale di $city è $day-$month-$year"

# inserimento valori nel file di log
record=$(echo -e "$year\t$month\t$day\t${obs_temp}\t${fc_temp}")
echo -e "$record" >> "$SCRIPT_DIR/weather_city.log"