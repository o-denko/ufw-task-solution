#!/bin/bash

OUTPUT_FILE="$1"

sudo ufw allow from 172.168.0.100 port 3000 to any port 3306 proto tcp
sudo ufw allow from 192.168.32.55 to any port 3005
sudo ufw reject 3005
sudo ufw allow in on eth0 to any port 8099
sudo ufw limit 6050:6055/tcp

sudo ufw --force enable
sudo ufw status numbered > "$OUTPUT_FILE"
