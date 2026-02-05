CREATE TABLE hc.services (
    service_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    service_name VARCHAR(150) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO hc.services (service_name) VALUES
('Painting & Renovation'),
('Outdoor Care'),
('Home Cleaning & Hygiene'),
('Repairs & Maintenance'),
('Food & Event Services'),
('Home Design & Decor'),
('Grooming & Wellness');
