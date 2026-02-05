CREATE TABLE hc.sub_categories (
    sub_category_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    sub_category_name VARCHAR(150) NOT NULL,
    category_id UUID NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0),
    is_active BOOLEAN DEFAULT TRUE,
    created_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_category
        FOREIGN KEY (category_id)
        REFERENCES hc.categories(category_id)
        ON DELETE CASCADE
);

INSERT INTO hc.sub_categories (sub_category_name, category_id, price) VALUES
('Kitchen Deep Cleaning', 'f55728d0-9cea-418a-91f6-5299da9be42f', 899.00),
('Fan Installation', 'de7b8a94-83ab-438d-8562-6b48c3e3441f', 299.00),
('Garden Maintenance (Monthly)', '0b44a98a-cf89-4dd2-8d54-a3de4558d25e', 2999.00),
('Bathroom Deep Cleaning', 'f55728d0-9cea-418a-91f6-5299da9be42f', 499.00),
('Cockroach Control Treatment', '19025788-969f-4c6b-a76d-388b9d2b91f', 1299.00),
('Full Arms & Legs Waxing', '7af01d11-0253-45e1-b09d-187e49411a0b', 799.00),
('Curtain Rod & Wall Decor Installation', '1180ebb8-dadd-4ca5-a4e3-a639b6c2e1b1', 599.00),
('Lawn Mowing', '0b44a98a-cf89-4dd2-8d54-a3de4558d25e', 799.00),
('Beard Trim & Shape', '56e3c403-432b-4024-a145-810e6a220f7c', 149.00),
('Relaxation Body Massage (60 Min)', '264be4b9-f6d6-43c2-80fb-50eb3b9ef2ca', 1999.00),
('Bathroom Waterproofing', 'e21a0c2e-0cb5-4603-8085-835341e942f2', 6999.00),
('Interior Design Consultation Visit', '4c870af0-e685-48aa-8e1a-423f75d47ded', 1499.00),
('Washing Machine Repair Visit', 'b7404e90-bbfb-4b17-8e44-9e2a8b4904f5', 299.00),
('Tap Leakage Fix', '26ff86a1-2228-4cd9-911d-0c0da91590c2', 199.00),
('Classic Full Home Cleaning (2 BHK)', '2d6c57f6-8d56-42d5-ad73-c6fe63eca41d', 2999.00),
('Home Catering (Per Plate)', '9bc4bf73-62e0-47bb-a9fb-5e443b9ce099', 299.00),
('Birthday Party Event Setup', '6bfc24eb-dfde-4a5b-aba6-9c46e55e4437', 9999.00),
('Men Haircut', '56e3c403-432b-4024-a145-810e6a220f7c', 249.00),
('Switch Board Repair', 'de7b8a94-83ab-438d-8562-6b48c3e3441f', 199.00),
('Classic Full Home Cleaning (1 BHK)', '2d6c57f6-8d56-42d5-ad73-c6fe63eca41d', 1999.00),
('Women Haircut & Styling', '7af01d11-0253-45e1-b09d-187e49411a0b', 499.00),
('False Ceiling Repair', '968e27c1-af31-4085-92ba-fc03570f5649', 2499.00),
('Sofa Cleaning (3 Seater)', '3eed7c95-6d58-4b84-b1a7-709d7868fc4c', 799.00),
('Interior Wall Painting (Per Room)', 'c096d3a0-54b7-497c-b73f-8193be63821f', 3499.00);
