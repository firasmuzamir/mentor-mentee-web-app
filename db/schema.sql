CREATE TABLE IF NOT EXISTS users (
  id INTEGER PRIMARY KEY,
  email TEXT,
  display_name TEXT,
  password TEXT,
  dob TEXT,
  profile_image BLOB,
  user_type TEXT CHECK(user_type IN('mentee', 'mentor')),
  bio TEXT
);

CREATE UNIQUE INDEX user_emails 
ON users (email);

CREATE TABLE IF NOT EXISTS admins (
  id INTEGER PRIMARY KEY,
  email TEXT,
  display_name TEXT,
  password TEXT
);