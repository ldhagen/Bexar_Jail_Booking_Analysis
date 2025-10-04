#!/bin/bash
set -e

echo "Starting Jail Booking Analyzer..."

# Ensure proper permissions
chown -R www-data:www-data /var/www/html/data

# Check if data directory exists and has CSV files
if [ -d "/var/www/html/data" ]; then
    echo "Data directory found with $(find /var/www/html/data -name '*.csv' | wc -l) CSV files"
else
    echo "WARNING: Data directory not found at /var/www/html/data"
fi

# Execute the main command
echo "Starting Apache..."
exec "$@"
