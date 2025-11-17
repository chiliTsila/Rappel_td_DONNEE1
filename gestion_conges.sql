CREATE DATABASE gestion_conges;
\c gestion_conges;

CREATE TABLE team (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE contract_type (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

CREATE TABLE employee (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    team_id INTEGER REFERENCES team(id) ON DELETE SET NULL,
    contract_type_id INTEGER REFERENCES contract_type(id) ON DELETE SET NULL
);

CREATE TABLE leave_request (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employee(id) ON DELETE CASCADE,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    CHECK (end_date >= start_date)
);

INSERT INTO team (name) VALUES
('Développement'),
('Marketing'),
('RH');

INSERT INTO contract_type (name) VALUES
('CDI'),
('CDD'),
('Stage');

INSERT INTO employee (first_name, last_name, team_id, contract_type_id) VALUES
('Tsilavina', 'Nambininarivo', 1, 1),
('Rotsy', 'Rafidiarison', 2, 2),
('Diary', 'Andrianambinintsoa', 1, 3),
('Iary', 'Andrianambinintso', NULL, 1),
('Rohy', 'Nambininarivo', 3, 1),
('Kevin', 'Williams', NULL, 2),
('Tiana', 'Rakotovao', 1, 1),
('Miora', 'Andrianantenaina', 2, 3);


INSERT INTO leave_request (employee_id, start_date, end_date) VALUES
(1, '2025-01-10', '2025-01-15'),
(2, '2025-02-02', '2025-02-05'),
(3, '2025-11-16', '2025-11-18'),
(5, '2025-11-17', '2025-11-17');


SELECT id, first_name, last_name
FROM employee
WHERE team_id IS NULL;


SELECT e.id, e.first_name, e.last_name
FROM employee e
LEFT JOIN leave_request l ON e.id = l.employee_id
WHERE l.id IS NULL;


SELECT l.id AS leave_id,
       l.start_date,
       l.end_date,
       e.first_name,
       e.last_name,
       t.name AS team_name
FROM leave_request l
JOIN employee e ON l.employee_id = e.id
LEFT JOIN team t ON e.team_id = t.id
ORDER BY l.start_date, l.end_date;


SELECT ct.name AS contract_type,
       COUNT(e.id) AS employee_count
FROM contract_type ct
LEFT JOIN employee e ON ct.id = e.contract_type_id
GROUP BY ct.name
ORDER BY employee_count DESC;


SELECT COUNT(DISTINCT employee_id) AS employees_on_leave_today
FROM leave_request
WHERE CURRENT_DATE BETWEEN start_date AND end_date;


SELECT DISTINCT e.id, e.first_name, e.last_name, t.name AS team_name
FROM leave_request l
JOIN employee e ON l.employee_id = e.id
LEFT JOIN team t ON e.team_id = t.id
WHERE CURRENT_DATE BETWEEN l.start_date AND l.end_date
ORDER BY e.last_name, e.first_name;
