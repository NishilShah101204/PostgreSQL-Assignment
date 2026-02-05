ALTER TABLE hc.users ADD COLUMN role_id INT;
ALTER TABLE ADD COLUMN CONSTRAINT fk_user_role
FOREIGN KEY (role_id)
REFERENCES hc.roles(role_id);

UPDATE hc.users SET role_id = 1 WHERE email = 'nishil.shah@gmail.com';
 
UPDATE hc.users SET role_id = 2 WHERE email = 'priya.verma@gmail.comn';
 
UPDATE hc.users SET role_id = 3
WHERE email IN (
    'sneha.iyer@gmail.com',
    'suresh.reddy@example.com',
    'kavita.joshi@example.com',
    'arjun.mehta@example.com',
    'ankit.gupta@example.com',
    'amit.patel@gmail.com'
);
 
UPDATE hc.users SET role_id = 4
WHERE email IN (
    'rohit.kumar@gmail.com',
    'neha.malhotra@example.com'
);
 