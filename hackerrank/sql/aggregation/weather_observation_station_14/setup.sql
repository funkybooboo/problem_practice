-- STATION table. LAT_N / LONG_W are DECIMAL for exact arithmetic
-- (HackerRank uses Oracle NUMBER semantics; FLOAT sums are imprecise).
CREATE TABLE station (
    id     INT,
    city   VARCHAR(21),
    state  VARCHAR(20),
    lat_n  DECIMAL(9,4),
    long_w DECIMAL(9,4)
);

INSERT INTO station (id, city, state, lat_n, long_w) VALUES
    (1,  'Kissee Mills', 'MO',  717.5000, 1402.0000),
    (2,  'Kissee Mills', 'MO',  717.5000, 1402.0000),
    (3,  'Arlington',    'TX',   32.7000,  -97.1000),
    (4,  'Escondido',    'CA',   33.1000, -117.1000),
    (5,  'Rio',          'NY',   41.4000,  -73.6000),
    (6,  'Marlborough',  'MA',   42.3000,  -71.5000),
    (7,  'Athens',       'OH',   39.3000,  -82.1000),
    (8,  'Erie',         'PA',   42.1000,  -80.1000),
    (9,  'Westminster',  'CO',   39.8000, -105.0000),
    (10, 'Urbana',       'IL',   40.1000,  -88.2000);
