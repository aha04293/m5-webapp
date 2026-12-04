#!/bin/sh
set -e
echo "started at $(date)" > /opt/webapp/www/started.txt
cd /opt/webapp/www
exec python3 -m http.server 8080
