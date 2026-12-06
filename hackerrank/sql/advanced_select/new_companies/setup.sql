-- Amber's conglomerate: Company, Lead_Manager, Senior_Manager, Manager,
-- Employee (sample data from the problem statement)
CREATE TABLE Company (
    company_code VARCHAR(10),
    founder      VARCHAR(30)
);

CREATE TABLE Lead_Manager (
    lead_manager_code VARCHAR(10),
    company_code       VARCHAR(10)
);

CREATE TABLE Senior_Manager (
    senior_manager_code VARCHAR(10),
    lead_manager_code   VARCHAR(10),
    company_code        VARCHAR(10)
);

CREATE TABLE Manager (
    manager_code        VARCHAR(10),
    senior_manager_code VARCHAR(10),
    lead_manager_code   VARCHAR(10),
    company_code        VARCHAR(10)
);

CREATE TABLE Employee (
    employee_code       VARCHAR(10),
    manager_code        VARCHAR(10),
    senior_manager_code VARCHAR(10),
    lead_manager_code   VARCHAR(10),
    company_code        VARCHAR(10)
);

INSERT INTO Company (company_code, founder) VALUES
    ('c1', 'Monika'),
    ('c2', 'Samantha');

INSERT INTO Lead_Manager (lead_manager_code, company_code) VALUES
    ('LM1', 'c1'),
    ('LM2', 'c2');

INSERT INTO Senior_Manager (senior_manager_code, lead_manager_code, company_code) VALUES
    ('SM1', 'LM1', 'c1'),
    ('SM2', 'LM1', 'c1'),
    ('SM3', 'LM2', 'c2');

INSERT INTO Manager (manager_code, senior_manager_code, lead_manager_code, company_code) VALUES
    ('M1', 'SM1', 'LM1', 'c1'),
    ('M2', 'SM3', 'LM2', 'c2'),
    ('M3', 'SM3', 'LM2', 'c2');

INSERT INTO Employee (employee_code, manager_code, senior_manager_code, lead_manager_code, company_code) VALUES
    ('E1', 'M1', 'SM1', 'LM1', 'c1'),
    ('E2', 'M1', 'SM1', 'LM1', 'c1'),
    ('E3', 'M2', 'SM3', 'LM2', 'c2'),
    ('E4', 'M3', 'SM3', 'LM2', 'c2');
