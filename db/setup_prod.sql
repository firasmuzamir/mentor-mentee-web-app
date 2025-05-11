-- This file should be used to start a fresh app server, with no users apart from one admin
--User types (2)
INSERT INTO user_types VALUES(0, 'Mentor');
INSERT INTO user_types VALUES(1, 'Mentee');
INSERT INTO user_types VALUES(2, 'Admin');

--The app settings
INSERT INTO app_settings VALUES('max_mentees', '6'); -- The default amount of max mentees

--Admins (1)
INSERT INTO users VALUES(1, 'admin@test.com', 'admin1', '25f43b1486ad95a1398e3eeb3d83bc4010015fcc9bedb35b432e00298d5021f7', NULL, NULL, 2, 'Admin bio here.');
INSERT INTO admins VALUES(1);

--Notification types
INSERT INTO notification_types VALUES(1, 'New user account created', 'You will need to be manually verified', NULL);
INSERT INTO notification_types VALUES(2, 'You have successfully signed up!', 'Add your profile details ', '/profile');

INSERT INTO notification_types VALUES(3, 'User has reported another account for being inappropriate - must be investigated', NULL, NULL);
INSERT INTO notification_types VALUES(4, 'You have been flagged!', 'An admin has flagged your account for violating guidelines', NULL);

INSERT INTO notification_types VALUES(5, 'A user has applied to be your mentee!', 'Check out their application ', '/matching');
INSERT INTO notification_types VALUES(6, 'You''ve got a match!', 'Check out your new mentor ', '/matching'); -- Escaping quotes by doubling
INSERT INTO notification_types VALUES(7, 'You''ve got a match!', 'Check out your new mentee ', '/matching');

INSERT INTO notification_types VALUES(8, 'A mentor you have applied to has become unavailable :(', 'Send new applications now ', '/matching');

INSERT INTO notification_types VALUES(9, 'You have been added to the waiting list due to inactivity', 'Don''t worry, you will now be visible to all mentors', NULL);

INSERT INTO notification_types VALUES(10, 'A user has sent a request for withdrawal from their match - investigate this request', NULL, NULL);
INSERT INTO notification_types VALUES(11, 'Your match has been withdrawn :(', ' Navigate available mentors to make a new match ', '/matching');

INSERT INTO notification_types VALUES(12, 'We have reached the end of the semester so your match has been withdrawn :( We hope to see you next semester!', NULL, NULL);

INSERT INTO notification_types VALUES(13, 'An admin has reassigned your match!', 'See the changes ', '/matching');
