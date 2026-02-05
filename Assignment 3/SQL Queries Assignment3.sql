-- Assignment 3

-- 1. Views & Materialized Views

-- a. Create a VIEW that displays:
-- i. user_id
-- ii. full_name (first_name + last_name)
-- iii. email
-- iv. role_name

CREATE VIEW hc.user_detail_view 
	AS SELECT u.user_id, u.first_name || ' ' || u.last_name as full_name, u.email, r.role_name 
	FROM hc.users u JOIN hc.roles r ON u.role_id = r.role_id;

SELECT * FROM hc.user_detail_view;

-- b. Create a VIEW that shows only active users created in the last 30 days.

CREATE VIEW hc.active_user_view 
	AS SELECT user_id,  first_name || ' ' || last_name as full_name 
	FROM hc.users 
	WHERE is_active = 'true' AND created_date >= current_timestamp - interval '30 days';

SELECT * FROM hc.active_user_view;

-- c. Create a MATERIALIZED VIEW that stores:
-- i. role_name
-- ii. total_users per role

CREATE MATERIALIZED VIEW hc.role_detail_view 
	AS SELECT r.role_name, count(u.user_id) as total_user 
	from hc.users u RIGHT JOIN hc.roles r on r.role_id = u.role_id 
	group by r.role_id;

select * from hc.role_detail_view;

-- d. Write a query to refresh the materialized view.
REFRESH MATERIALIZED VIEW hc.role_detail_view;


-- 2. Functions

-- a. Create a SQL function that:
-- i. Accepts a role_id as input
-- ii. Returns the total number of users for that role



CREATE OR REPLACE FUNCTION hc.calculate_user(p_role_id INT)
RETURNS INT AS $$
    SELECT COUNT(*)
    FROM hc.users
    WHERE role_id = p_role_id;
$$ LANGUAGE sql;

select hc.calculate_user(3);

-- b. Create a PL/pgSQL function that:
-- i. Accepts a user_id
-- ii. Returns the user’s full name

CREATE OR REPLACE FUNCTION hc.detail_user (
	IN p_user_id UUID,
	OUT full_name VARCHAR(100)
)
LANGUAGE plpgsql
AS $$ BEGIN
select first_name|| ' ' || last_name INTO full_name FROM hc.users where user_id = p_user_id;

END;
$$;

select * from hc.detail_user('02f2a134-b734-4391-b5e8-0090bc956404')

-- c. Create a function that:
-- i. Accepts birth_date
-- ii. Returns calculated age

CREATE OR REPLACE FUNCTION hc.calculate_age(
	IN p_birth_date DATE,
	OUT Age INT
)
LANGUAGE plpgsql
AS $$ BEGIN
select extract (year from age(current_date, p_birth_date)) INTO Age from hc.users where birth_date = p_birth_date;
END;
$$;

select hc.calculate_age('10/12/2004')

-- d. Create a function that:
-- i. Returns all users created today

CREATE OR REPLACE FUNCTION hc.today_user(
	OUT user_name VARCHAR(100)
)
LANGUAGE plpgsql
AS $$ BEGIN
select first_name|| ' ' || last_name INTO user_name from hc.users where created_date::date = current_date;
END;
$$;

select hc.today_user();
-- INSERT INTO hc.users  (first_name, last_name, email, password_user, birth_date, address, mobile_number, role_id) VALUES
-- ('Mehul', 'Mehta', 'mehul.mehta@email.com', 'pwd12', '20/04/2004','Adajan, Surat, Gujarat','5252431582','3')

-- e. Demonstrate usage of:
-- i. IN parameters	
-- ii. OUT parameters
-- iii. RETURN TABLE

-- Demonstration of IN, RETURN TABLE
CREATE OR REPLACE FUNCTION hc.demo (
    IN p_user_id UUID                
)
RETURNS TABLE(user_name VARCHAR(100), email_id VARCHAR(100), DOB DATE)
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN QUERY
    SELECT first_name , email, birth_date
    FROM hc.users
    WHERE user_id = p_user_id;
END;
$$;
	

select * from hc.demo('02f2a134-b734-4391-b5e8-0090bc956404')

-- Demonstration of OUT

CREATE OR REPLACE FUNCTION hc.today_user(
	OUT user_name VARCHAR(100)
)
LANGUAGE plpgsql
AS $$ BEGIN
select first_name|| ' ' || last_name INTO user_name from hc.users where created_date::date = current_date;
END;
$$;

select hc.today_user()



-- 3. Stored Procedures

-- a. Create a stored procedure to:
-- i. Insert a new user
-- ii. Validate email uniqueness
-- iii. Set created_date automatically

CREATE OR REPLACE PROCEDURE hc.create_user(
	p_first_name VARCHAR(100),
	p_last_name VARCHAR(100),
	p_email VARCHAR(100),
	p_password VARCHAR(100),
	p_birth_date DATE,
	p_address VARCHAR(100),
	p_mobile_no VARCHAR(100),
	p_role_id INT
)
LANGUAGE plpgsql
AS $$ BEGIN
	IF EXISTS(select 1 from hc.users where email = p_email) THEN 
		RAISE EXCEPTION 'Email ID is already exists! Use another.';
	END IF;

	INSERT INTO hc.users(first_name, last_name, email, password_user, created_date, birth_date, address, mobile_number, role_id) 
		VALUES (p_first_name, p_last_name, p_email,p_password, NOW(), p_birth_date, p_address, p_mobile_no, p_role_id);

	RAISE NOTICE 'User created succefully';

END;
$$;
call hc.create_user('John', 'Doe', 'john.doe@email.com', 'pwd13', '2004-06-15', 'New York', '9876543210', '4')
SELECT * FROM hc.users;

-- b. Create a stored procedure that:
-- i. Soft deletes a user (is_deleted = true)

CREATE OR REPLACE PROCEDURE hc.delete_user (
	p_first_name VARCHAR(100)
)
LANGUAGE plpgsql
AS $$ BEGIN
	IF NOT EXISTS(select 1 from hc.users where first_name = p_first_name) THEN
		RAISE EXCEPTION 'user is not found'; 
	END IF;
	
	UPDATE hc.users SET is_deleted = 'true' where first_name = p_first_name;
	
	RAISE NOTICE 'user deleted succefully';
END;
$$;

call hc.delete_user('John');
SELECT * FROM hc.users;

-- c. Create a stored procedure that:
-- i. Updates user role

CREATE OR REPLACE PROCEDURE hc.update_role (
	p_first_name VARCHAR(100),
	p_new_role_id INT
)
LANGUAGE plpgsql
AS $$ BEGIN
	IF NOT EXISTS(select 1 from hc.users where first_name = p_first_name) THEN
	RAISE EXCEPTION 'user is not found'; END IF;
	UPDATE hc.users SET role_id = p_new_role_id where first_name = p_first_name;
	RAISE NOTICE 'user role updated succefully';
END;
$$;

call hc.update_role('John', '4');
SELECT * FROM hc.users;

-- d. Logs old role and new role into an audit table
CREATE TABLE hc.log_role_table(user_id UUID,first_name VARCHAR(100),old_role_id INT, new_role_id INT);
---------------------- 
CREATE OR REPLACE PROCEDURE hc.log_table (
	p_first_name VARCHAR(100),
	p_new_role_id INT
)
LANGUAGE plpgsql
AS $$
BEGIN
	IF NOT EXISTS(select 1 from hc.users where first_name = p_first_name) THEN
	RAISE EXCEPTION 'user is not found'; END IF;

	INSERT INTO hc.log_role_table (user_id,first_name,old_role_id, new_role_id) 
		select user_id,first_name,role_id,p_new_role_id from hc.users where first_name = p_first_name;
	
	UPDATE hc.users SET role_id = p_new_role_id where first_name = p_first_name;
	RAISE NOTICE 'user role updated succefully';
END;
$$;

call hc.log_table('John', '4');
SELECT * FROM hc.log_role_table;
SELECT * FROM hc.users;

-- 4. Triggers
-- a. Create a trigger that:
-- i. Automatically updates modified_date on UPDATE of users 
-- table

CREATE OR REPLACE FUNCTION hc.set_modified_date()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
	NEW.modified_date = current_timestamp;
	RETURN NEW;
END; 
$$ ;

CREATE TRIGGER modify_date
BEFORE UPDATE ON hc.users
FOR EACH ROW
EXECUTE FUNCTION hc.set_modified_date();

update hc.users set role_id = '4' where first_name = 'John';

-- b. Create a trigger that:
-- i. Prevents deletion of users
-- ii. Raises an exception if DELETE is attempted

CREATE OR REPLACE FUNCTION hc.delete_prevention()
RETURNS TRIGGER 
LANGUAGE plpgsql
AS $$
BEGIN
RAISE EXCEPTION 'You can not delete the user';
END;
$$;

CREATE TRIGGER prevent_deletion
BEFORE DELETE ON hc.users
FOR EACH ROW
EXECUTE FUNCTION hc.delete_prevention();

-- c. Create an AFTER INSERT trigger to:
-- i. Log user creation into an audit table

CREATE TABLE hc.user_audit(
	audit_id SERIAL PRIMARY KEY,
	user_id UUID NOT NULL,
	first_name VARCHAR(100),
	last_name VARCHAR(100),
	creation_time TIME DEFAULT now()
);

CREATE OR REPLACE FUNCTION hc.audit_table()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
	insert into hc.user_audit(user_id,first_name,last_name)
	values (NEW.user_id, NEW.first_name,NEW.last_name);
	return NEW;
END;
$$;

CREATE TRIGGER audit
AFTER INSERT ON hc.users
FOR EACH ROW
EXECUTE FUNCTION hc.audit_table()


-- 5. Cursors
-- a. Write a PL/pgSQL block using a cursor to:
-- i. Loop through all users
-- ii. Print user_id and email using RAISE NOTICE

DO $$
DECLARE
u hc.users%rowtype;
user_cursor CURSOR FOR
select * from hc.users;

BEGIN
OPEN user_cursor;
LOOP 	
fetch user_cursor into u;
exit when not found;

RAISE NOTICE 'User ID: % Email : % ',
	u.user_id,
	u.email;
END LOOP;

CLOSE user_cursor;

END;
$$;
