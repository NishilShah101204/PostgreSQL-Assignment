-- Assignment 1
-- a. Write SQL queries for the following requirements:
-- i. select * from hc.users order by created_date desc;
select * 
	from hc.users;

-- ii. Fetch only user name (first_name + last_name) and emai
select first_name, last_name,email 
	from hc.users;

-- iii. Fetch only inactive users
select * 
	from hc.users 
	where is_active = false;

-- iv. Users whose first_name starts with 'A' and last_name ends with 'i'
select * 
	from hc.users 
	where first_name 
	LIKE 'A%' 
	AND last_name LIKE '%i';

-- v. Users whose email contains '@example'
select * 
	from hc.users 
	where email 
	like '%example%';

-- vi. Case-insensitive search for first_name starting with 'A'
select * 
	from hc.users 
	where first_name like 'A%';

-- vii. Users ordered by created_date (descending)
select * 
	from hc.users 
	order by created_date desc;

-- viii. Top 5 latest created users
select * 
	from hc.users 
	order by created_date desc limit 5;

-- ix. Second page of results (5 records per page)
select * 
	from hc.users limit 5 offset 5;