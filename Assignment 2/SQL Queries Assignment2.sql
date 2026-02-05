-- Assignment 2
-- 1. Aggregate Functions (COUNT, SUM, AVG, MIN, MAX)

-- a. Count the total number of users
select COUNT(user_id) 
	as no_of_users 
	from hc.users;

-- b. Count the number of active users
select COUNT(user_id) 
	as no_of_users 
	from hc.users 
	where is_active = 'true';

-- c. Count the number of users per role
select  r.role_id, r.role_name, count(u.user_id)  as Total_users
	from hc.users u
	RIGHT JOIN hc.roles r
	ON u.role_id = r.role_id
	GROUP BY r.role_id;

-- d. Find the minimum and maximum birth_date of users
select max(birth_date) as Younger, min(birth_date) as Older 
	from hc.users;

-- e. Calculate the average age of user
select avg(age(current_date ,birth_date)) as age 
	from hc.users;

-- f. Count total categories per service type
select s.service_id, s.service_name, count(c.category_id) as Total_Categories
	from hc.categories c
	RIGHT JOIN hc.services s
	ON c.service_id = s.service_id
	GROUP BY s.service_id;

-- g. Count total sub-categories per category
select  c.category_id , c.category_name,  count(s.sub_category_id)as Total_sub_categories
	from hc.sub_categories s
	RIGHT JOIN hc.categories c
	ON s.category_id = c.category_id
	GROUP BY c.category_id;




-- 2. GROUP BY & HAVING

-- a. Fetch the number of users grouped by role
select  r.role_id, r.role_name, count(u.user_id)  as Total_users
	from hc.users u
	RIGHT JOIN hc.roles r
	ON u.role_id = r.role_id
	GROUP BY r.role_id;

-- b. Fetch roles having more than 2 users
select  r.role_id, r.role_name, count(u.user_id)  as Total_users
	from hc.users u
	JOIN hc.roles r
	ON u.role_id = r.role_id
	GROUP BY r.role_id 
	having count(u.user_id)> 2 ;

-- c. Fetch service types having more than 3 categories
SELECT s.service_id, s.service_name 
	FROM hc.categories c 
	JOIN hc.services s
	ON c.service_id = s.service_id 
	GROUP BY s.service_id 
	HAVING COUNT(c.category_id) > 3;

-- d. Fetch categories having at least 2 sub-categories
select  c.category_id , c.category_name,  count(s.sub_category_id)as Total_sub_categories
	from hc.sub_categories s
	RIGHT JOIN hc.categories c
	ON s.category_id = c.category_id
	GROUP BY c.category_id
	having count(c.category_id) >1;

-- e. Fetch users grouped by birth year
select count(user_id), extract (year from birth_date) as birth_year 
	from hc.users 
	GROUP BY birth_year;

-- f. Fetch birth years having more than 5 users
select count(user_id), extract (year from birth_date) as birth_year 
	from hc.users 
	GROUP BY birth_year 
	having count(user_id) > 2;




-- 3. Joins

-- a. INNER JOIN:
-- i. Fetch categories with service type names
select c.category_name, s.service_name 
	from hc.categories as c 
	JOIN hc.services as s 
	ON c.service_id = s.service_id;

-- b. LEFT JOIN
-- i. Fetch all service types including those without categories
select s.service_name 
	from hc.services as s 
	LEfT JOIN hc.categories as c 
	ON c.service_id = s.service_id;

-- c. RIGHT JOIN:
-- i. Fetch all categories even if they have no sub-categories
select c.category_name, s.sub_category_name 
	from hc.sub_categories as s 
	RIGHT JOIN hc.categories as c 
	ON c.category_id = s.category_id;




-- 4. EXISTS
-- a. Fetch roles that have at least one user
select role_name 
	from hc.roles r 
	where exists 
		(select 1 from hc.users u where u.role_id = r.role_id );

-- b. Fetch service types that have categories
select service_name 
	from hc.services s 
	where exists 
		(select 1 from hc.categories c where s.service_id = c.service_id);

-- c. Fetch categories that have sub-categories
select category_name 
	from hc.categories c 
	where exists 
		(select 1 from hc.sub_categories s where c.category_id = s.category_id);

-- d. Fetch users whose role exists
select first_name, last_name 
	from hc.users u 
	where exists 
		(select 1 from hc.roles r where r.role_id = u.role_id);




-- 5. Common Table Expression (CTE)
-- a. Use a CTE to count the number of categories per service type       								

with count_category as(
	select count(category_id), service_id from hc.categories group by service_id
)
select * from count_category; 




-- 6. Constraints
	
-- a. UNIQUE Constraint:
-- i. Ensure users.email is unique
alter table hc.users 
	add constraint unique_email 
	UNIQUE(email);

-- b. FOREIGN KEY Constraints:
-- i. users → roles
alter table hc.users 
	add constraint fk_role 
	foreign key (role_id) 
	references hc.roles(role_id) 
	on delete restrict on update cascade;

-- ii. categories → service_types
alter table hc.categories 
	add constraint fk_service 
	foreign key (service_id) 
	references hc.services(service_id) 
	on delete restrict on update cascade;

-- iii. sub_categories → categories
alter table hc.sub_categories 
	add constraint fk_category 
	foreign key (category_id) 
	references hc.categories(category_id) 
	on delete restrict on update cascade;

-- c. CHECK Constraints:

-- i. Mobile number must have a valid length
alter table hc.users 
	add constraint valid_mobile 
	CHECK(char_length(mobile_number)=10);

ALTER TABLE hc.users
	ALTER COLUMN mobile_number TYPE NUMERIC
	USING mobile_number::numeric;

-- ii. birth_date must be a past date
alter table hc.users 
	add constraint valid_birth_date 
	CHECK (birth_date < current_date);




-- 7. Indexes
-- a. Create an index on users.email
create index idx_users_email 
	on hc.users(email);




-- 8. Date & Time Handling
-- a. Fetch users created today
select user_id, first_name, last_name 
	from hc.users 
	where created_date::date = current_date;

-- b. Fetch users created in the last 30 days
select user_id, first_name, last_name 
	from hc.users 
	where created_date >= current_timestamp - interval '30 days';

select * from hc.users

-- c. Extract year from users.birth_date
select extract(year from birth_date) as birth_year 
	from hc.users ;

-- d. Calculate age of each user

-- select (extract(year from current_date) - extract(year from birth_date)) as age from hc.users;
select age(current_date,birth_date) as age 
	from hc.users;

-- e. Group users by birth year
select count(user_id), extract(year from birth_date) as birth_year 
	from hc.users group by extract(year from birth_date);




-- 9. Window Functions (ROW_NUMBER, RANK, LAG, LEAD)

-- a. Assign row numbers to users within each role based on created_date
select user_id ,first_name, last_name, 
	ROW_NUMBER() over(partition by role_id order by created_date) as row_num 
	from hc.users;

-- b. Rank roles based on number of users
select no_users, role_id, 
	RANK() over (order by no_users desc) 
	from (select count(user_id) as no_users, role_id from hc.users group by role_id);

-- c. Use LAG to fetch previous user creation date per role
select 
	user_id, first_name, last_name, role_id,
	LAG(created_date) over (partition by role_id order by created_date) as prev_creation_date 
from hc.users
order by role_id

-- d. Use LEAD to fetch next user creation date per role
select 
	user_id, first_name, last_name, role_id ,
	LEAD(created_date) over (partition by role_id order by created_date) as prev_creation_date 
from hc.users
order by role_id;

-- e. Fetch the second oldest user per role
Select * from(select first_name, last_name, 
	ROW_NUMBER() over(partition by role_id order by birth_date) As rnk 
	from hc.users)
	WHERE rnk=2;