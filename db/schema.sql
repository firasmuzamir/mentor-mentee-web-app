CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY,
    email TEXT UNIQUE,
    display_name TEXT,
    password TEXT,
    dob TEXT,
    profile_image BLOB,
    user_type INTEGER REFERENCES user_types (user_type) ON DELETE CASCADE,
    bio TEXT
);

--Tables managing the type of users
CREATE TABLE IF NOT EXISTS user_types (
    user_type INTEGER PRIMARY KEY,
    type_name TEXT UNIQUE
);

CREATE TABLE IF NOT EXISTS mentees (
    -- ON DELETE CASCADE means that if the user doesn't exist anymore the mentee will be deleted too
    id INTEGER PRIMARY KEY REFERENCES users (id) ON DELETE CASCADE,
    goals TEXT,
    unmatched_since TEXT
);

CREATE TABLE IF NOT EXISTS mentors (
    id INTEGER PRIMARY KEY REFERENCES users (id) ON DELETE CASCADE,
    exp_start_date TEXT,
    expertise TEXT,
    max_mentees INTEGER,
    experienced_mentor_since TEXT DEFAULT NULL -- null if not an experienced mentor
);

CREATE TABLE IF NOT EXISTS admins (
    id INTEGER PRIMARY KEY REFERENCES users (id) ON DELETE CASCADE,
    login_first_time INTEGER
);

CREATE TABLE IF NOT EXISTS admin_email_request (id INTEGER PRIMARY KEY, email TEXT);

--Tables managing mentor/mentee matching functionality
CREATE TABLE IF NOT EXISTS waiting_users (
    id INTEGER PRIMARY KEY REFERENCES mentees (id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS matching_requests (
    mentee_id INTEGER REFERENCES mentees (id) ON DELETE CASCADE,
    mentor_id INTEGER REFERENCES mentors (id) ON DELETE CASCADE,
    application_message TEXT,
    PRIMARY KEY (mentee_id, mentor_id) -- Allows us to make a composite primary key
);

CREATE TABLE IF NOT EXISTS matched_users (
    mentee_id INTEGER REFERENCES mentees (id) ON DELETE CASCADE,
    mentor_id INTEGER REFERENCES mentors (id) ON DELETE CASCADE,
    PRIMARY KEY (mentee_id, mentor_id)
);

CREATE TABLE IF NOT EXISTS withdraw_requests (
    requested_id INTEGER REFERENCES users (id) ON DELETE CASCADE,
    withdraw_from_id INTEGER REFERENCES users (id) ON DELETE CASCADE,
    reason TEXT,
    PRIMARY KEY (requested_id, withdraw_from_id)
);

--Tables managing additional information for/about users
CREATE TABLE IF NOT EXISTS reported_users (
    report_id INTEGER,
    id INTEGER REFERENCES users (id) ON DELETE CASCADE,
    reason TEXT,
    date_issued TEXT,
    PRIMARY KEY (report_id, id)
);

CREATE TABLE IF NOT EXISTS flags (
    report_id INTEGER,
    id INTEGER REFERENCES users (id) ON DELETE CASCADE,
    reason TEXT,
    date_issued TEXT,
    PRIMARY KEY (report_id, id)
);

CREATE TABLE IF NOT EXISTS notification_types (
    notify_type INTEGER PRIMARY KEY,
    notify_description TEXT,
    secondary_text TEXT,
    link TEXT
);

CREATE TABLE IF NOT EXISTS notifications (
    id INTEGER PRIMARY KEY,
    user_id INTEGER REFERENCES users (id) ON DELETE CASCADE,
    notification_type INTEGER REFERENCES notification_types (notify_type) ON DELETE CASCADE,
    date TEXT
);

--A key-value table for settings to do with the application as a whole
CREATE TABLE IF NOT EXISTS app_settings (key_name TEXT PRIMARY KEY, value_text TEXT);