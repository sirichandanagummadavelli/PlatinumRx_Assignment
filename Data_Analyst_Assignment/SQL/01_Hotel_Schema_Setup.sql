-- Creating users table
CREATE TABLE users (
    user_id VARCHAR(50),
    name VARCHAR(100),
    phone_number VARCHAR(15),
    mail_id VARCHAR(100),
    billing_address TEXT
);

-- Creating bookings table
CREATE TABLE bookings (
    booking_id VARCHAR(50),
    booking_date DATETIME,
    room_no VARCHAR(50),
    user_id VARCHAR(50)
);  

-- Creating items table
CREATE TABLE items (
    item_id VARCHAR(50),
    item_name VARCHAR(100),
    item_rate DECIMAL(10,2)
);

-- Creating booking commercials table
CREATE TABLE booking_data (
    rec_id VARCHAR(50),
    booking_id VARCHAR(50),
    bill_id VARCHAR(50),
    bill_date DATETIME,
    item_code VARCHAR(50),
    qty DECIMAL(10,2)
);

-- Sample inserts (kept minimal for understanding)
INSERT INTO items VALUES ('itm1','Paratha',20),('itm2','Curry',90);