INSERT INTO user_types VALUES(0, 'Mentor');
INSERT INTO user_types VALUES(1, 'Mentee');

INSERT INTO users VALUES(1, 'mentee@test.com', 'mentee1', 'cd7c4ea25a2e7ee7308894562a69a98fe820119d14eed380f653597a4b872598', NULL, NULL, 1, replace(replace('Hi, I''m mentee1 and this is some information about me.\r\nThis is some more information about me!','\r',char(13)),'\n',char(10)));
INSERT INTO users VALUES(2, 'mentor@test.com', 'mentor1', '7736692dd2d7e7027765056554d804308020a2189bb76938e381aab7a3ee5254', NULL, NULL, 0, replace(replace('This is a bio for mentor1, some different information.\r\nMentor1 also has this piece of information.','\r',char(13)),'\n',char(10)));

INSERT INTO mentors VALUES(2, '01-01-2025', 'Expert in Networks.');
INSERT INTO mentees VALUES(1, 'My Goals are to improve at networking');

INSERT INTO matched_users VALUES(1, 2);