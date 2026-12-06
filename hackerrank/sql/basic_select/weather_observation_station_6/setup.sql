-- STATION table (schema per the problem statement)
CREATE TABLE station (
    id     INT,
    city   VARCHAR(21),
    state  VARCHAR(20),
    lat_n  FLOAT,
    long_w FLOAT
);

INSERT INTO station (id, city, state, lat_n, long_w) VALUES
    (1,  'Kissee Mills', 'MO', 717.5,   1402.0),
    (2,  'Kissee Mills', 'MO', 717.5,   1402.0),
    (3,  'Arlington',    'TX', 32.7,   -97.1),
    (4,  'Escondido',    'CA', 33.1,   -117.1),
    (5,  'Rio',          'NY', 41.4,    -73.6),
    (6,  'Marlborough',  'MA', 42.3,    -71.5),
    (7,  'Athens',       'OH', 39.3,    -82.1),
    (8,  'Erie',         'PA', 42.1,    -80.1),
    (9,  'Westminster',  'CO', 39.8,   -105.0),
    (10, 'Urbana',       'IL', 40.1,    -88.2);
