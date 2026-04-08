CREATE TABLE clinics (
    cid VARCHAR(50),
    clinic_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50)
);

CREATE TABLE customers (
    uid VARCHAR(50),
    name VARCHAR(100),
    mobile VARCHAR(15)
);

CREATE TABLE sales (
    order_id VARCHAR(50),
    uid VARCHAR(50),
    cid VARCHAR(50),
    amount DECIMAL(10,2),
    txn_time DATETIME,
    channel VARCHAR(50)
);

CREATE TABLE clinic_expenses (
    exp_id VARCHAR(50),
    cid VARCHAR(50),
    description TEXT,
    amount DECIMAL(10,2),
    exp_time DATETIME
);