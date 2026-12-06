-- Students + Grades (sample data from the problem statement)
CREATE TABLE students (
    id    INT,
    name  VARCHAR(30),
    marks INT
);

CREATE TABLE grades (
    grade    INT,
    min_mark INT,
    max_mark INT
);

INSERT INTO students (id, name, marks) VALUES
    (1, 'Julia',    88),
    (2, 'Samantha', 68),
    (3, 'Maria',    99),
    (4, 'Scarlet',  78),
    (5, 'Ashley',   63),
    (6, 'Jane',     81);

INSERT INTO grades (grade, min_mark, max_mark) VALUES
    (1,  0,   9),
    (2, 10,  19),
    (3, 20,  29),
    (4, 30,  39),
    (5, 40,  49),
    (6, 50,  59),
    (7, 60,  69),
    (8, 70,  79),
    (9, 80,  89),
    (10, 90, 100);
