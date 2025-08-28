#!/bin/bash
set -e  # exit on any error

# Check if DB_HOST is set
if [ -z "$DB_HOST" ]; then
  echo "DB_HOST not set"
  exit 1
fi

echo "Waiting for database at $DB_HOST..."
# Wait until the database is ready
until nc -z "$DB_HOST" 5432; do
  echo "Database not ready, retrying in 2s..."
  sleep 2
done

echo "Database is up! Starting Node.js app..."
exec node index.js
