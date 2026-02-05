-- Assignment 4

-- 1. Transactions & ACID
-- a. Write a transaction that:
-- i. Inserts a new user
-- ii. Updates user status
-- iii. Commits only if both operations succeed

BEGIN;

INSERT INTO hc.users
(first_name, last_name, email, password_user, birth_date, address, mobile_number, role_id)
VALUES
('Suresh', 'Patel', 'suyggfuresh.patel@example.com', 'pwd14', '05-09-2003', 'Pal, Surat, Gujarat', 1285412401, '4');

UPDATE hc.users
SET is_active = 'false'
WHERE first_name = 'Suresh' AND last_name = 'Patel';

COMMIT;


SELECT * FROM hc.users;

-- b. Write a transaction that:
-- i. Inserts data into two tables

BEGIN;

INSERT INTO hc.users
(first_name, last_name, email, password_user, birth_date, address, mobile_number, role_id)
VALUES
('Paresh', 'Patel', 'paresh.patel@example.com', 'pwd15', '25-04-2003', 'Bodakdev, Ahmedabad, Gujarat', 8515412401, '3');

INSERT INTO hc.services
(service_name)
VALUES
('Mental Theraphy');

COMMIT;

-- c. Rolls back if any statement fails

BEGIN;

SAVEPOINT sp1;

INSERT INTO hc.users
(first_name, last_name, email, password_user, birth_date, address, mobile_number, role_id)
VALUES
('Paresh', 'Patel', 'pasddsddresh.patel@example.com', 'pwd15', '25-04-2003', 'Bodakdev, Ahmedabad, Gujarat', 8595412401, '3');
ROLLBACK TO sp1;



SAVEPOINT sp2;
INSERT INTO hc.services
(service_name)
VALUES
('Mental Theraphy');

ROLLBACK TO sp2;
COMMIT;




-- 2. Security Basics
-- a. Create database roles for:
-- i. db_admin
-- ii. app_owner
-- iii. app_user
-- iv. app_readonly

CREATE ROLE db_admin;
CREATE ROLE app_owner;
CREATE ROLE app_user;
CREATE ROLE app_readonly;

-- b. Grant appropriate privileges using:
-- i. GRANT

GRANT ALL PRIVILEGES 
	ON DATABASE homecare_db 
	TO db_admin;
GRANT ALL PRIVILEGES 
	ON SCHEMA hc 
	TO app_owner;
GRANT SELECT, DELETE, UPDATE, INSERT 
	ON TABLE hc.users 
	TO app_user;
GRANT SELECT 
	ON TABLE hc.users 
	TO app_readonly;

-- c. Revoke privileges using:
-- i. REVOKE

REVOKE ALL PRIVILEGES 
	ON DATABASE homecare_db 
	FROM db_admin;
REVOKE ALL PRIVILEGES 
	ON SCHEMA hc 
	FROM app_owner;
REVOKE SELECT, DELETE, UPDATE, INSERT 
	ON TABLE hc.users 
	FROM app_user;
REVOKE SELECT 
	ON TABLE hc.users 
	FROM app_readonly;

-- d. Demonstrate:
-- i. Schema-level security
GRANT ALL PRIVILEGES 
	ON SCHEMA hc 
	TO db_admin;
GRANT ALL PRIVILEGES 
	ON SCHEMA hc 
	TO app_owner;
GRANT ALL PRIVILEGES 
	ON SCHEMA hc 
	TO app_user;
GRANT ALL PRIVILEGES 
	ON SCHEMA hc 
	TO app_readonly;

-- ii. Table-level security
GRANT SELECT, INSERT, UPDATE, DELETE 
	ON TABLE hc.users 
	TO db_admin;
GRANT SELECT, INSERT, UPDATE, DELETE 
	ON TABLE hc.users 
	TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE 
	ON TABLE hc.users 
	TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE 
	ON TABLE hc.users 
	TO app_readonly;

-- e. Revoke all default privileges from:
-- i. PUBLIC role on database
-- ii. PUBLIC role on schema
REVOKE ALL PRIVILEGES 
	ON DATABASE homecare_db 
	FROM PUBLIC;
REVOKE ALL PRIVILEGES 
	ON SCHEMA hc 
	FROM PUBLIC;

-- f. Grant appropriate privileges on the schema to:
-- i. app_user
-- ii. app_readonly
GRANT USAGE,CREATE 
	ON SCHEMA hc 
	TO app_user;
GRANT USAGE 
	ON SCHEMA hc 
	TO app_readonly;

-- g. Table & Object Privileges

-- i. Grant permissions to app_user to:
-- 1. SELECT
-- 2. INSERT
-- 3. UPDATE
-- 4. DELETE
-- on all tables in schema hc

GRANT SELECT, INSERT, UPDATE, DELETE 
	ON ALL TABLES IN SCHEMA hc 
	TO app_user;

-- ii. Grant permissions to app_readonly to:
-- 1. SELECT only
-- on all tables in schema hc.
GRANT SELECT 
	ON ALL TABLES IN SCHEMA hc 
	TO app_readonly;

-- iii. Prevent app_user from:
-- 1. Dropping tables

ALTER TABLE hc.sub_categories 
	OWNER TO db_admin;
REVOKE CREATE 
	ON SCHEMA hc 
	FROM app_user;

-- 2. Truncating tables
REVOKE TRUNCATE 
	ON ALL TABLES IN SCHEMA hc 
	FROM app_user;
