#!/bin/bash

cd ./db

# Remove and recreate db to reset it
# Using a separate DB so running production server doesn't affect dev db
rm db_prod.sqlite3
touch db_prod.sqlite3


sqlite3 db_prod.sqlite3 ".read schema.sql"
sqlite3 db_prod.sqlite3 ".read setup_prod.sql"

# Return to project root
cd ..
docker build --tag sinatra-app .
docker compose up -d
docker attach sinatra-server
