#!/bin/bash
set -e

# Remove a potentially pre-existing server.pid for Rails
rm -f /app/tmp/pids/server.pid

# Wait for database to be ready
until mysql -h "$DATABASE_HOST" -u "$DATABASE_USERNAME" -p"$DATABASE_PASSWORD" -e "SELECT 1" > /dev/null 2>&1; do
  echo "Waiting for database..."
  sleep 2
done

# Run database migrations
bundle exec rake db:migrate 2>/dev/null || bundle exec rake db:setup

exec "$@"
