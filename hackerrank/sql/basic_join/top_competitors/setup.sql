-- Hackers, Challenges, Difficulty, Submissions (sample data from the statement)
CREATE TABLE hackers (
    hacker_id INT,
    name      VARCHAR(30)
);

CREATE TABLE challenges (
    challenge_id     INT,
    hacker_id        INT,
    difficulty_level INT
);

CREATE TABLE difficulty (
    difficulty_level INT,
    score            INT
);

CREATE TABLE submissions (
    submission_id INT,
    hacker_id     INT,
    challenge_id  INT,
    score         INT
);

INSERT INTO hackers (hacker_id, name) VALUES
    (5580,  'Rose'),
    (8439,  'Angela'),
    (27205, 'Frank'),
    (52243, 'Patrick'),
    (52348, 'Lisa'),
    (57645, 'Kimberly'),
    (77726, 'Bonnie'),
    (83082, 'Michael'),
    (86870, 'Todd'),
    (90411, 'Joe');

INSERT INTO challenges (challenge_id, hacker_id, difficulty_level) VALUES
    (4810,  77726, 4),
    (21089, 27205, 1),
    (36566, 5560,  7),
    (66730, 52243, 6),
    (71085, 52243, 2);

INSERT INTO difficulty (difficulty_level, score) VALUES
    (1, 20),
    (2, 30),
    (3, 40),
    (4, 60),
    (5, 80),
    (6, 100),
    (7, 120);

INSERT INTO submissions (submission_id, hacker_id, challenge_id, score) VALUES
    (68628, 77726, 36566,  30),
    (65300, 77726, 21089,  10),
    (40326, 52243, 36566,  77),
    (8941,  27205, 4810,    4),
    (83554, 77726, 66730,  30),
    (43353, 52243, 66730,   0),
    (55385, 52348, 71085,  20),
    (39784, 27205, 71085,  23),
    (94613, 86870, 71085,  30),
    (45788, 52348, 36566,   0),
    (93058, 86870, 36566,  30),
    (7344,  8439,  66730,  92),
    (2721,  8439,  4810,   36),
    (523,   5560,  71085,   4),
    (49105, 52348, 66730,   0),
    (55877, 57645, 66730,  80),
    (38355, 27205, 66730,  35),
    (3924,  8439,  36566,  80),
    (97397, 90411, 66730, 100),
    (84162, 83082, 4810,   40),
    (97431, 90411, 71085,  30);
