CREATE TABLE hc.categories (
    category_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    category_name VARCHAR(150) NOT NULL,
    service_id UUID NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_service
        FOREIGN KEY (service_id)
        REFERENCES hc.services(service_id)
        ON DELETE CASCADE
);

INSERT INTO hc.categories (category_name, service_id) VALUES
('Gardening & Lawn Care', '1e5132d4-1d4d-4448-b743-990ac86e81f0'),
('Furniture & Decor Installation', '9fdecefc-d45f-45e7-a029-e0c47c42c063'),
('Pest Control', '1e5132d4-1d4d-4448-b743-990ac86e81f0'),
('Massage & Therapy', 'f5f8b396-8cf7-4396-8394-8c4b421dabd6'),
('Plumbing Services', '816a1e43-f6bd-4b62-baf1-9c43890b633b'),
('Full Home Cleaning', '2c61ef78-4f9d-432a-99de-76921634180e'),
('Sofa, Carpet & Mattress Cleaning', '2c61ef78-4f9d-432a-99de-76921634180e'),
('Interior Design Consultation', '9fdecefc-d45f-45e7-a029-e0c47c42c063'),
('Men Grooming at Home', 'f5f8b396-8cf7-4396-8394-8c4b421dabd6'),
('Event Management', '9991fd3d-99a7-488d-ba57-0e37f20455ef'),
('Women Salon at Home', 'f5f8b396-8cf7-4396-8394-8c4b421dabd6'),
('Minor Renovation Work', '1a1a0f2a-f636-4728-a6e7-4c9c03b1341f'),
('Home Catering', '9991fd3d-99a7-488d-ba57-0e37f20455ef'),
('Appliance Repair', '816a1e43-f6bd-4b62-baf1-9c43890b633b'),
('Interior Painting', '1a1a0f2a-f636-4728-a6e7-4c9c03b1341f'),
('Electrical Services', '816a1e43-f6bd-4b62-baf1-9c43890b633b'),
('Waterproofing', '1a1a0f2a-f636-4728-a6e7-4c9c03b1341f'),
('Bathroom & Kitchen Cleaning', '2c61ef78-4f9d-432a-99de-76921634180e');