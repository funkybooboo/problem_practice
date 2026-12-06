-- CITY + COUNTRY (schema per the problem statement; sample data compact)
CREATE TABLE city (
    id          INT,
    name        VARCHAR(17),
    countrycode VARCHAR(3),
    district    VARCHAR(20),
    population  INT
);

CREATE TABLE country (
    code      VARCHAR(3),
    name      VARCHAR(44),
    continent VARCHAR(13),
    region    VARCHAR(25)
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
    (10,   'Nairobi',        'KEN', 'Nairobi',       4400000),
    (11,   'Cairo',          'EGY', 'Cairo',         9500000),
    (1661, 'Arlington',      'USA', 'Texas',          380000);

INSERT INTO country (code, name, continent, region) VALUES
    ('USA', 'United States', 'North America', 'North America'),
    ('JPN', 'Japan',         'Asia',           'Eastern Asia'),
    ('NLD', 'Netherlands',   'Europe',         'Western Europe'),
    ('MCO', 'Monaco',        'Europe',         'Western Europe'),
    ('BRA', 'Brazil',        'South America',  'South America'),
    ('KEN', 'Kenya',         'Africa',         'Eastern Africa'),
    ('EGY', 'Egypt',         'Africa',         'Northern Africa');
