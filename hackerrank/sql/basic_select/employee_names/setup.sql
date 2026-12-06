-- Employee table (schema per the problem statement)
CREATE TABLE employee (
    employee_id INT,
    name        VARCHAR(20),
    months      INT,
    salary      INT
);

INSERT INTO employee (employee_id, name, months, salary) VALUES
    (1,  'Rose',     15, 1968),
    (2,  'Angela',   17, 3443),
    (3,  'Frank',    11, 1608),
    (4,  'Patrick',  16, 1345),
    (5,  'Lisa',     11, 2330),
    (6,  'Kimberly', 19, 3721),
    (7,  'Bonnie',    7, 2971),
    (8,  'Michael',  17, 2017),
    (9,  'Todd',      9, 3396),
    (10, 'Joe',       7, 2733);
