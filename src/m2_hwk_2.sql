-- Filename: m2_hwk_2.sql
-- Author: Colorado Online
-- Student Name: [Enter your full name here]

CREATE DATABASE m2hwk2db;
USE m2hwk2db;

CREATE TABLE employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    position VARCHAR(100) NOT NULL,
    department VARCHAR(100) NOT NULL,
    hire_date DATE NOT NULL
);

INSERT INTO employees (name, position, department, hire_date) VALUES
('Jamal Washington', 'Software Engineer', 'IT', '2023-05-10'),
('Aaliyah Brown', 'UX Designer', 'Design', '2023-06-15'),
('Liam O\'Connor', 'Data Scientist', 'Analytics', '2022-09-01'),
('Emma Müller', 'Project Manager', 'Operations', '2021-03-20'),
('Carlos Ramirez', 'Sales Executive', 'Sales', '2022-11-05'),
('Sofia Gonzalez', 'Marketing Analyst', 'Marketing', '2023-01-12'),
('Fatima Al-Mansour', 'HR Specialist', 'HR', '2023-02-28'),
('John Smith', 'Accountant', 'Finance', '2020-07-19'),
('Grace Lee', 'Legal Advisor', 'Legal', '2021-08-23'),
('Ethan Chen', 'Network Engineer', 'IT', '2022-04-30');

CREATE TABLE paychecks (
    paycheck_id INT AUTO_INCREMENT PRIMARY KEY,
    employee_id INT NOT NULL,
    pay_date DATE NOT NULL,
    gross_salary DECIMAL(10,2) NOT NULL,
    deductions DECIMAL(10,2) NOT NULL,
    net_salary DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

INSERT INTO paychecks (employee_id, pay_date, gross_salary, deductions, net_salary) VALUES (1, '2025-08-31', 7080.75, 1047.16, 6033.59);
INSERT INTO paychecks (employee_id, pay_date, gross_salary, deductions, net_salary) VALUES (1, '2025-09-30', 7033.98, 1042.30, 5991.68);
INSERT INTO paychecks (employee_id, pay_date, gross_salary, deductions, net_salary) VALUES (1, '2025-10-31', 7080.92, 921.58, 6159.34);

INSERT INTO paychecks (employee_id, pay_date, gross_salary, deductions, net_salary) VALUES (2, '2025-08-31', 6361.71, 942.65, 5419.06);
INSERT INTO paychecks (employee_id, pay_date, gross_salary, deductions, net_salary) VALUES (2, '2025-09-30', 6507.71, 925.40, 5582.31);
INSERT INTO paychecks (employee_id, pay_date, gross_salary, deductions, net_salary) VALUES (2, '2025-10-31', 6599.80, 950.85, 5648.95);

INSERT INTO paychecks (employee_id, pay_date, gross_salary, deductions, net_salary) VALUES (3, '2025-08-31', 7250.35, 1001.65, 6248.70);
INSERT INTO paychecks (employee_id, pay_date, gross_salary, deductions, net_salary) VALUES (3, '2025-09-30', 7317.86, 999.89, 6317.97);
INSERT INTO paychecks (employee_id, pay_date, gross_salary, deductions, net_salary) VALUES (3, '2025-10-31', 7186.72, 1078.47, 6108.25);

INSERT INTO paychecks (employee_id, pay_date, gross_salary, deductions, net_salary) VALUES (4, '2025-08-31', 6867.67, 1064.13, 5803.54);
INSERT INTO paychecks (employee_id, pay_date, gross_salary, deductions, net_salary) VALUES (4, '2025-09-30', 6793.17, 922.60, 5870.57);
INSERT INTO paychecks (employee_id, pay_date, gross_salary, deductions, net_salary) VALUES (4, '2025-10-31', 6680.61, 888.46, 5792.15);

INSERT INTO paychecks (employee_id, pay_date, gross_salary, deductions, net_salary) VALUES (5, '2025-08-31', 5996.08, 893.98, 5102.10);
INSERT INTO paychecks (employee_id, pay_date, gross_salary, deductions, net_salary) VALUES (5, '2025-09-30', 6094.18, 890.14, 5204.04);
INSERT INTO paychecks (employee_id, pay_date, gross_salary, deductions, net_salary) VALUES (5, '2025-10-31', 6115.57, 831.56, 5284.01);

INSERT INTO paychecks (employee_id, pay_date, gross_salary, deductions, net_salary) VALUES (6, '2025-08-31', 5912.30, 803.44, 5108.86);
INSERT INTO paychecks (employee_id, pay_date, gross_salary, deductions, net_salary) VALUES (6, '2025-09-30', 5709.85, 861.47, 4848.38);
INSERT INTO paychecks (employee_id, pay_date, gross_salary, deductions, net_salary) VALUES (6, '2025-10-31', 5831.25, 923.48, 4907.77);

INSERT INTO paychecks (employee_id, pay_date, gross_salary, deductions, net_salary) VALUES (7, '2025-08-31', 6126.45, 950.76, 5175.69);
INSERT INTO paychecks (employee_id, pay_date, gross_salary, deductions, net_salary) VALUES (7, '2025-09-30', 6224.17, 869.83, 5354.34);
INSERT INTO paychecks (employee_id, pay_date, gross_salary, deductions, net_salary) VALUES (7, '2025-10-31', 6176.74, 852.62, 5324.12);

INSERT INTO paychecks (employee_id, pay_date, gross_salary, deductions, net_salary) VALUES (8, '2025-08-31', 6277.24, 881.34, 5395.90);
INSERT INTO paychecks (employee_id, pay_date, gross_salary, deductions, net_salary) VALUES (8, '2025-09-30', 6259.88, 826.16, 5433.72);
INSERT INTO paychecks (employee_id, pay_date, gross_salary, deductions, net_salary) VALUES (8, '2025-10-31', 6509.49, 944.12, 5565.37);

INSERT INTO paychecks (employee_id, pay_date, gross_salary, deductions, net_salary) VALUES (9, '2025-08-31', 6466.45, 978.43, 5488.02);
INSERT INTO paychecks (employee_id, pay_date, gross_salary, deductions, net_salary) VALUES (9, '2025-09-30', 6506.03, 920.16, 5585.87);
INSERT INTO paychecks (employee_id, pay_date, gross_salary, deductions, net_salary) VALUES (9, '2025-10-31', 6610.17, 974.85, 5635.32);

INSERT INTO paychecks (employee_id, pay_date, gross_salary, deductions, net_salary) VALUES (10, '2025-08-31', 7005.66, 974.34, 6031.32);
INSERT INTO paychecks (employee_id, pay_date, gross_salary, deductions, net_salary) VALUES (10, '2025-09-30', 6904.81, 1006.22, 5898.59);
INSERT INTO paychecks (employee_id, pay_date, gross_salary, deductions, net_salary) VALUES (10, '2025-10-31', 6836.12, 1083.81, 5752.31);

CREATE TABLE users (
    id INT PRIMARY KEY,
    passwd VARCHAR(255) NOT NULL,
    FOREIGN KEY (id) REFERENCES employees(employee_id)
);

INSERT INTO users (id, passwd) VALUES (1, '$2b$12$WP6MJ06tWzXbffHEDvvH1e5dfOj9w2gGBOWIbLfuzfWm.wIHdm/0u');
INSERT INTO users (id, passwd) VALUES (2, '$2b$12$8wlLoh6gfZokO6sxNB8ZkOB8XQejRNn/xf./zlvK6RCrG64J2I72q');
INSERT INTO users (id, passwd) VALUES (3, '$2b$12$8KwQcGdyUQS5NyEa4Zl2k.ZikLPmhNUc1YMdhKNXXjXqcsHi20Ly6');
INSERT INTO users (id, passwd) VALUES (4, '$2b$12$oUKh8dTLyImMd.4EuJsiB.K5hVDqH4PcjA9DX48Jt.loUv2nBhBgm');
INSERT INTO users (id, passwd) VALUES (5, '$2b$12$LifjiRKov/f5327tzcVQX..KBFR95h9yxc1Xmj7jy57Va6nLTb6FS');
INSERT INTO users (id, passwd) VALUES (6, '$2b$12$pcN6jf82DmKzaqjc5c5yeujB29UyG6o4gn1B4ecsJEBTtp/3TbIku');
INSERT INTO users (id, passwd) VALUES (7, '$2b$12$4VMwu1aTr2ica5V0vJ7hfOJGsc.zQMc1Ki88X902nSNpPzcJxryUy');
INSERT INTO users (id, passwd) VALUES (8, '$2b$12$RH5ARvaEu9/MN0fV63WdWebxn8o8SwfSlmD.aZplaS2iyUOk/aYbu');
INSERT INTO users (id, passwd) VALUES (9, '$2b$12$Hz12uEtpoJ1WzWmIda2Sj.3Adt7eA15/k4shPIU0V9Xu19yp4O5SS');
INSERT INTO users (id, passwd) VALUES (10, '$2b$12$KTZr9MEsXrCL.ATxkaSQceI7ZH/LhWBU0A5jZLr/WwI1iPmUjacSm');

CREATE USER 'm2hwk2'@'%' IDENTIFIED BY 'easy123';
GRANT ALL PRIVILEGES ON m2hwk2db.* TO 'm2hwk2'@'%';
