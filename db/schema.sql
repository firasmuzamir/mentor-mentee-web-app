CREATE TABLE user_login (
  id INTEGER PRIMARY KEY,
  username TEXT,
  password TEXT,
  date_of_birth TEXT,
  course TEXT,
  user_type TEXT,
);

CREATE TABLE mentee_profile (
  id INTEGER PRIMARY KEY,
  username TEXT,
  year TEXT,
  bio TEXT,
  course TEXT,
  user_type TEXT,
);