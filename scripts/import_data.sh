#!/bin/bash
# import_data.sh
# Script to import OpenFlights data into PostgreSQL

DB_NAME="openflights_db"

echo "Starting data import into database: $DB_NAME"

# Import airlines
psql -d $DB_NAME -c "\copy airlines FROM 'data/airlines.dat' WITH (FORMAT csv, NULL '\N')"
echo "✅ Imported airlines"

# Import airports
psql -d $DB_NAME -c "\copy airports FROM 'data/airports.dat' WITH (FORMAT csv, NULL '\N')"
echo "✅ Imported airports"

# Import routes
psql -d $DB_NAME -c "\copy routes FROM 'data/routes.dat' WITH (FORMAT csv, NULL '\N')"
echo "✅ Imported routes"

# Import planes
psql -d $DB_NAME -c "\copy planes FROM 'data/planes.dat' WITH (FORMAT csv, NULL '\N')"
echo "✅ Imported planes"

# Import countries
psql -d $DB_NAME -c "\copy countries FROM 'data/countries.dat' WITH (FORMAT csv, NULL '\N')"
echo "✅ Imported countries"

echo "🎉 All data imported successfully!"
