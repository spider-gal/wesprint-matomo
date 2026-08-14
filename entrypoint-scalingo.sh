#!/bin/bash
set -e

if [ -n "$SCALINGO_MYSQL_URL" ]; then
  proto_removed="${SCALINGO_MYSQL_URL#mysql://}"
  creds="${proto_removed%%@*}"
  rest="${proto_removed#*@}"
  export MATOMO_DATABASE_USERNAME="${creds%%:*}"
  export MATOMO_DATABASE_PASSWORD="${creds#*:}"
  hostport="${rest%%/*}"
  export MATOMO_DATABASE_HOST="${hostport%%:*}"
  export MATOMO_DATABASE_PORT="${hostport#*:}"
  export MATOMO_DATABASE_DBNAME="${rest#*/}"
  export MATOMO_DATABASE_ADAPTER="mysql"
  export MATOMO_DATABASE_TABLES_PREFIX="matomo_"
fi

PORT="${PORT:-80}"
sed -ri "s/^Listen 80/Listen ${PORT}/" /etc/apache2/ports.conf
sed -ri "s/:80>/:${PORT}>/" /etc/apache2/sites-available/*.conf

exec docker-entrypoint.sh "$@"
