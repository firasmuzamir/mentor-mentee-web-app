--User types (2)
INSERT INTO
    user_types
VALUES
    (0, 'Mentor');

INSERT INTO
    user_types
VALUES
    (1, 'Mentee');

INSERT INTO
    user_types
VALUES
    (2, 'Admin');

--The app settings
INSERT INTO
    app_settings
VALUES
    ('max_mentees', '6');

-- The default amount of max mentees
--Mentees (6)
INSERT INTO
    users
VALUES
    (
        1,
        'mentee@test.com',
        'mentee1',
        'cd7c4ea25a2e7ee7308894562a69a98fe820119d14eed380f653597a4b872598',
        '01-01-2006',
        NULL,
        1,
        replace (
            replace (
                'Hi, I''m mentee1 and this is some information about me.\r\nThis is some more information about me!',
                '\r',
                char(13)
            ),
            '\n',
            char(10)
        )
    );

INSERT INTO
    mentees
VALUES
    (1, 'My Goals are to improve at networking', NULL);

INSERT INTO
    users
VALUES
    (
        2,
        'mentee2@test.com',
        'mentee2',
        '1a7029b45ccfb67cfb1370ad1d86e27ec4856280b4fd5cb5d0e1f6a4c39aab29',
        '01-01-2007',
        NULL,
        1,
        replace (
            replace (
                'Hi, I''m mentee2 and this is a slightly different description.\r\nAnd then this is some more information about me!',
                '\r',
                char(13)
            ),
            '\n',
            char(10)
        )
    );

INSERT INTO
    mentees
VALUES
    (
        2,
        'My Goals are to pass algorithms and data structures',
        NULL
    );

INSERT INTO
    users
VALUES
    (
        3,
        'mentee3@test.com',
        'mentee3',
        '76d34f00f652bac0cba372816b1b20acccf8ca3293f1f480fdbefe5865bcae40',
        '01-01-2005',
        NULL,
        1,
        replace (
            replace (
                'Hi, I''m mentee3 and this is a short description',
                '\r',
                char(13)
            ),
            '\n',
            char(10)
        )
    );

INSERT INTO
    mentees
VALUES
    (
        3,
        'My Goals are to stop crying after the miro assignment',
        NULL
    );

INSERT INTO
    users
VALUES
    (
        4,
        'mentee4@test.com',
        'mentee4',
        'c3891bf523d51e1bf8474170ff1107e1ad03cb5cbc2ce48e68c97ba9817a994d',
        '01-01-2002',
        NULL,
        1,
        replace (
            replace (
                'Hi, I''m mentee4 and this is some information about me.\r\nThis is some more information about me!\r\nThis is some more information about me!\r\nThis is some more information about me!\r\nThis is some more information about me!',
                '\r',
                char(13)
            ),
            '\n',
            char(10)
        )
    );

INSERT INTO
    mentees
VALUES
    (
        4,
        'My Goals are to finish the java assignment',
        NULL
    );

INSERT INTO
    users
VALUES
    (
        5,
        'mentee5@test.com',
        'mentee5',
        '68ac2c14bc06fb54c0816ef490427f5c2e140fb93115f88e5d19e8b54f0e97eb',
        '01-01-2001',
        NULL,
        1,
        replace (
            replace (
                'Hi, I''m mentee5 and this is some information about me.\r\nI want to finish this assignment with a really good mark, here is me crowding out the line with my description: ~ ~~ ~ ~ ~ ~ ~ ~ ~ ~ ~~ ~ ~~ ~ ~ ~  ~~ ~ ~ ~ ~~ ~~ ~~ ~ ~~ ~~ ~~ ~~~ ~~ ~ ~~ ~~ ~~ ~ ~ ~~~ ~~ ~~ ~ ~~ ~~ ~~ ~~ ~~ ~~ ~~ ~ ~~ ~ ~~ ~~ ',
                '\r',
                char(13)
            ),
            '\n',
            char(10)
        )
    );

INSERT INTO
    mentees
VALUES
    (
        5,
        'My Goals are to finish this assignment with a good mark',
        NULL
    );

INSERT INTO
    users
VALUES
    (
        6,
        'mentee6@test.com',
        'mentee6',
        '66c10ac26aa433ad72fcdd780c9031d5af81e2f1acbfbd8c7c8204a87a0105cb',
        '01-01-2000',
        NULL,
        1,
        replace (
            replace (
                'Hi, I''m mentee6 and this is some information about me.\r\nThis is some more information about me!',
                '\r',
                char(13)
            ),
            '\n',
            char(10)
        )
    );

INSERT INTO
    mentees
VALUES
    (
        6,
        'My Goals are to drop out of computer science',
        strftime ('%d-%m-%Y', 'now')
    );

-- Sets the date to the current date to ensure tests aren't broken
--Mentors (2)
INSERT INTO
    users
VALUES
    (
        7,
        'mentor@test.com',
        'mentor1',
        '7736692dd2d7e7027765056554d804308020a2189bb76938e381aab7a3ee5254',
        NULL,
        NULL,
        0,
        replace (
            replace (
                'This is a bio for mentor1, some different information.\r\nMentor1 also has this piece of information.',
                '\r',
                char(13)
            ),
            '\n',
            char(10)
        )
    );

INSERT INTO
    mentors
VALUES
    (
        7,
        '01-01-2020',
        'Expert in Networks.',
        3,
        '01-04-2024'
    );

INSERT INTO
    users
VALUES
    (
        8,
        'mentor2@test.com',
        'mentor2',
        '52d71045472490b8a369811bab4d90081c4a55c0dc80cfb6c86f00a0e2333fb3',
        NULL,
        NULL,
        0,
        replace (
            replace (
                'This is a bio for mentor2, some different information.',
                '\r',
                char(13)
            ),
            '\n',
            char(10)
        )
    );

INSERT INTO
    mentors
VALUES
    (
        8,
        '09-05-2023',
        'Expert in Algorithms and Data Structures.',
        5,
        NULL
    );

--Admins (1)
INSERT INTO
    users
VALUES
    (
        9,
        'admin@test.com',
        'admin1',
        '25f43b1486ad95a1398e3eeb3d83bc4010015fcc9bedb35b432e00298d5021f7',
        NULL,
        NULL,
        2,
        'Admin bio here.'
    );

INSERT INTO
    admins
VALUES
    (9, 0);

--Notification types
INSERT INTO
    notification_types
VALUES
    (
        1,
        'New user account created',
        'You will need to be manually verified',
        NULL
    );

INSERT INTO
    notification_types
VALUES
    (
        2,
        'You have successfully signed up!',
        'Add your profile details ',
        '/profile'
    );

INSERT INTO
    notification_types
VALUES
    (
        3,
        'User has reported another account for being inappropriate - must be investigated',
        NULL,
        NULL
    );

INSERT INTO
    notification_types
VALUES
    (
        4,
        'You have been flagged!',
        'An admin has flagged your account for violating guidelines',
        NULL
    );

INSERT INTO
    notification_types
VALUES
    (
        5,
        'A user has applied to be your mentee!',
        'Check out their application ',
        '/matching'
    );

INSERT INTO
    notification_types
VALUES
    (
        6,
        'You''ve got a match!',
        'Check out your new mentor ',
        '/matching'
    );

-- Escaping quotes by doubling
INSERT INTO
    notification_types
VALUES
    (
        7,
        'You''ve got a match!',
        'Check out your new mentee ',
        '/matching'
    );

INSERT INTO
    notification_types
VALUES
    (
        8,
        'A mentor you have applied to has become unavailable :(',
        'Send new applications now ',
        '/matching'
    );

INSERT INTO
    notification_types
VALUES
    (
        9,
        'You have been added to the waiting list due to inactivity',
        'Don''t worry, you will now be visible to all mentors',
        NULL
    );

INSERT INTO
    notification_types
VALUES
    (
        10,
        'A user has sent a request for withdrawal from their match - investigate this request',
        NULL,
        NULL
    );

INSERT INTO
    notification_types
VALUES
    (
        11,
        'Your match has been withdrawn :(',
        ' Navigate available mentors to make a new match ',
        '/matching'
    );

INSERT INTO
    notification_types
VALUES
    (
        12,
        'We have reached the end of the semester so your match has been withdrawn :( We hope to see you next semester!',
        NULL,
        NULL
    );

INSERT INTO
    notification_types
VALUES
    (
        13,
        'An admin has reassigned your match!',
        'See the changes ',
        '/matching'
    );

-- Matches/Waiting List
--Admin request(1)
INSERT INTO
    admin_email_request
VALUES
    (1, 'adminrequestfail@test.com');

--Matches/Waiting List
-- mentee1 and mentee2 are matched to mentor1
INSERT INTO
    matched_users
VALUES
    (1, 7);

INSERT INTO
    matched_users
VALUES
    (2, 7);

-- mentee3, mentee4 and mentee5 are on the waiting list
INSERT INTO
    waiting_users
VALUES
    (3);

INSERT INTO
    waiting_users
VALUES
    (4);

-- mentee5 has requested to match with mentor2
-- mentee6 has requested to match with mentor1
INSERT INTO
    matching_requests
VALUES
    (5, 8, 'Please accept me I''m desperate');

-- Escaping quote by doubling it
INSERT INTO
    matching_requests
VALUES
    (
        6,
        7,
        'I''m really passionate about this subject and would love to learn!'
    );

-- mentee1 wants to withdraw from their match with mentor1
-- mentor1 wants to withdraw from their match with mentee2
INSERT INTO
    withdraw_requests
VALUES
    (1, 7, 'I am leaving the uni soon');

INSERT INTO
    withdraw_requests
VALUES
    (7, 2, 'Bored of this mentee');

-- Notifications for signup
INSERT INTO
    notifications
VALUES
    (1, 1, 2, '01-01-2025');

INSERT INTO
    notifications
VALUES
    (2, 2, 2, '01-01-2025');

INSERT INTO
    notifications
VALUES
    (3, 3, 2, '01-01-2025');

INSERT INTO
    notifications
VALUES
    (4, 4, 2, '01-01-2025');

INSERT INTO
    notifications
VALUES
    (5, 5, 2, '01-01-2025');

INSERT INTO
    notifications
VALUES
    (6, 6, 2, '01-01-2025');

INSERT INTO
    notifications
VALUES
    (7, 7, 2, '01-01-2025');

INSERT INTO
    notifications
VALUES
    (8, 8, 2, '01-01-2025');

-- Notifications for matches
INSERT INTO
    notifications
VALUES
    (9, 1, 6, '01-01-2025');

INSERT INTO
    notifications
VALUES
    (10, 2, 6, '01-01-2025');

INSERT INTO
    notifications
VALUES
    (11, 7, 7, '01-01-2025');

INSERT INTO
    notifications
VALUES
    (12, 7, 7, '01-01-2025');

-- Notifications for waiting list
INSERT INTO
    notifications
VALUES
    (13, 3, 9, '01-01-2025');

INSERT INTO
    notifications
VALUES
    (14, 4, 9, '01-01-2025');

INSERT INTO
    notifications
VALUES
    (15, 5, 9, '01-01-2025');

-- Notifications for match requests
INSERT INTO
    notifications
VALUES
    (16, 8, 5, '01-01-2025');

INSERT INTO
    notifications
VALUES
    (17, 7, 5, '01-01-2025');

-- Reported users (2)
INSERT INTO
    reported_users
VALUES
    (1, 1, 'inappropriate behavior', '03-12-2025');

INSERT INTO
    reported_users
VALUES
    (2, 2, 'Graduating', '04-04-2025');

--Flags
-- mentor 1 is flagged once
INSERT INTO
    flags
VALUES
    (1, 7, 'Rude to mentee', '06-04-2025');

-- mentee6 is flagged twice
INSERT INTO
    flags
VALUES
    (
        2,
        6,
        'Said a naughty word in their bio',
        '12-04-2025'
    );

INSERT INTO
    flags
VALUES
    (3, 6, 'Was rude to an admin', '07-05-2025');
