CREATE TABLE IF NOT EXISTS users (
  email TEXT PRIMARY KEY,
  display_name TEXT,
  password TEXT,
  dob TEXT,
  profile_image BLOB,
  user_type TEXT CHECK(user_type IN('mentee', 'mentor')),
  bio TEXT
);

CREATE TABLE IF NOT EXISTS admins (
  email TEXT PRIMARY KEY,
  display_name TEXT,g
  password TEXT
);