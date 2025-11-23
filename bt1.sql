-- 1. Tạo bảng customers
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(50)
);

-- 2. Tạo bảng customer_log
CREATE TABLE customer_log (
    log_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(50),
    action_time TIMESTAMP
);

CREATE OR REPLACE FUNCTION log_new_customer()
RETURNS TRIGGER 
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO customer_log (customer_name, action_time)
    VALUES (NEW.name, NOW());
    
    RETURN NEW; 
END;
$$;

CREATE TRIGGER customer_insert_trigger
AFTER INSERT ON customers
FOR EACH ROW
EXECUTE FUNCTION log_new_customer();

INSERT INTO customers (name, email) VALUES
('Pham Van T', 'pham.van.t@example.com'),
('Hoang Thi U', 'hoang.thi.u@example.com');

SELECT * FROM customers;

SELECT * FROM customer_log;