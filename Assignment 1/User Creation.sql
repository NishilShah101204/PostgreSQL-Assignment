CREATE TABLE hc.users (
    user_id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_user VARCHAR(255) NOT NULL,
    created_by UUID NOT NULL,
    created_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    modified_by UUID NOT NULL,
    modified_date TIMESTAMP ,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    is_deleted BOOLEAN NOT NULL DEFAULT FALSE,
    birth_date DATE NOT NULL,
    address TEXT NOT NULL,
    mobile_number VARCHAR(20) NOT NULL,
    FOREIGN KEY (created_by) REFERENCES hc.users(user_id),
    FOREIGN KEY (modified_by) REFERENCES hc.users(user_id)
);  