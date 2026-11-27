#!/usr/bin/env bash
set -e

if [ $(docker ps --filter "name=etl" | grep -w 'etl' | wc -l) = 1 ]; then
  docker stop -t 1 etl && docker rm etl;
fi

echo "Download compose file"
curl -fsSL https://raw.githubusercontent.com/Feder8-Platform/ESFURN-Setup/refs/heads/master/RunETL/docker-compose.yml --output docker-compose.yml

read -p "Site [EMC]: " esfurn_site
esfurn_site=${esfurn_site:-EMC}
read -p "Input Data folder [./data]: " data_folder
data_folder=${data_folder:-./data}
read -p "Input filename [ESFURN_data_collection.xlsx]: " input_filename
input_filename=${input_filename:-ESFURN_data_collection.xlsx}
read -p "Date of last export yyyy-mm-dd [\"2024-05-01\"]: " date_last_export
date_last_export=${date_last_export:-\"2024-05-01\"}
read -p "DB password [feder8_admin]: " db_password
db_password=${db_password:-feder8_admin}

# -i.bak works with both GNU sed (Linux) and BSD sed (macOS); remove the backup afterwards
sed -i.bak \
  -e "s@esfurn_site@$esfurn_site@g" \
  -e "s@data_folder@$data_folder@g" \
  -e "s/date_last_export/$date_last_export/g" \
  -e "s/input_filename/$input_filename/g" \
  -e "s/db_password/$db_password/g" \
  docker-compose.yml
rm -f docker-compose.yml.bak

echo "Run ETL"
docker login harbor.esfurn.org
docker compose pull
docker compose run --rm --name etl etl