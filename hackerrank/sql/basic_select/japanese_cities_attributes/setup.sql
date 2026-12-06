-- CITY table (schema per the problem statement)
CREATE TABLE city (
    id          INT,
    name        VARCHAR(17),
    countrycode VARCHAR(3),
    district    VARCHAR(20),
    population  INT
);

INSERT INTO city (id, name, countrycode, district, population) VALUES
    (1,    'New York',       'USA', 'New York',       8400000),
    (2,    'Los Angeles',    'USA', 'California',     3900000),
    (3,    'Chicago',        'USA', 'Illinois',      2700000),
    (4,    'Kyoto',          'JPN', 'Kyoto',         1500000),
    (5,    'Osaka',          'JPN', 'Osaka',         2600000),
    (6,    'Rotterdam',      'NLD', 'Zuid-Holland',   600000),
    (7,    'Monaco',         'MCO', 'Monaco',          38000),
    (8,    'Rio de Janeiro', 'BRA', 'Rio de Janeiro', 6300000),
    (9,    'Sao Paulo',      'BRA', 'Sao Paulo',    12000000),
    (1661, 'Arlington',      'USA', 'Texas',          380000);
