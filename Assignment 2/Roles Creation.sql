CREATE TABLE hc.roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO hc.roles (role_name) 
VALUES
('Admin'),
('Manager'),
('Customer'),
('Service Provider');