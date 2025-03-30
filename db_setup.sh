#!/bin/bash

cd ./db
# Required utility which is available in our codio boxes
# Will not work without this dependency
create_db
sqlite3 db.sqlite3 ".read setup.sql"