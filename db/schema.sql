CREATE TABLE IF NOT EXISTS users (
  id INTEGER PRIMARY KEY,
  email TEXT UNIQUE,
  display_name TEXT,
  password TEXT,
  dob TEXT,
  profile_image BLOB,
  user_type INTEGER REFERENCES user_types(user_type),
  bio TEXT
);

--Tables managing the type of users

CREATE TABLE IF NOT EXISTS user_types (
  user_type INTEGER PRIMARY KEY,
  type_name TEXT UNIQUE
);

CREATE TABLE IF NOT EXISTS mentees (
  id INTEGER PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE, -- ON DELETE CASCADE means that if the user doesn't exist anymore the 
  goals TEXT                                                     -- entry in admins will also be deleted
);

CREATE TABLE IF NOT EXISTS mentors (
  id INTEGER PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
  mentee_count INTEGER,
  exp_start_date TEXT,
  expertise TEXT
);

CREATE TABLE IF NOT EXISTS admins (
  id INTEGER PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE
);

--Tables managing mentor/mentee matching functionality

CREATE TABLE IF NOT EXISTS waiting_list (
  id INTEGER PRIMARY KEY REFERENCES mentees(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS matching_requests (
  mentee_id INTEGER PRIMARY KEY REFERENCES mentees(id) ON DELETE CASCADE,
  mentor_id INTEGER PRIMARY KEY REFERENCES mentors(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS matched_users (
  mentee_id INTEGER PRIMARY KEY REFERENCES mentees(id) ON DELETE CASCADE,
  mentor_id INTEGER PRIMARY KEY REFERENCES mentors(id) ON DELETE CASCADE
);

--Tables managing additional information for/about users

CREATE TABLE IF NOT EXISTS reported_users (
  report_id INTEGER PRIMARY KEY,
  id INTEGER PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
  reason TEXT,
  date_issued TEXT
);

CREATE TABLE IF NOT EXISTS flags (
  flag_id INTEGER PRIMARY KEY,
  id INTEGER PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
  reason TEXT,
  date_issued TEXT
);

--To add: a notifications table