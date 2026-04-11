#!/bin/bash

wait_for_service() {
  local host=$1
  local port=$2
  local timeout=${3:-60}
  local start
  start=$(date +%s)
  while ! nc -z "$host" "$port" 2>/dev/null; do
    local now; now=$(date +%s)
    if [ $((now - start)) -ge "$timeout" ]; then
      echo "Timeout $host:$port"
      exit 1
    fi
    sleep 2
  done
  echo "$host:$port est joignable."
}

wait_for_service "${GLPI_DB_HOST:-db}" 3306 60
wait_for_service "redis" 6379 30

echo "Application des permissions..."
chown -R www-data:www-data /var/www/html/files /var/www/html/config
chmod -R 755 /var/www/html/files
chmod -R 775 /var/www/html/config

echo "Lancement d'Apache..."
exec apache2-foreground
