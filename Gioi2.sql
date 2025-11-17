CREATE TABLE customer (
    customer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    region VARCHAR(50)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customer(customer_id),
    total_amount DECIMAL(10, 2),
    order_date DATE,
    status VARCHAR(20) 
);

CREATE TABLE product (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    price DECIMAL(10, 2),
    category VARCHAR(50)
);

CREATE TABLE order_detail (
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES product(product_id),
    quantity INT,
    PRIMARY KEY (order_id, product_id)
);


INSERT INTO customer (full_name, region) VALUES
('Nguyễn Văn A', 'North'),
('Trần Thị B', 'South'),
('Lê Văn C', 'North'),
('Phạm Thị D', 'Central');

INSERT INTO orders (customer_id, total_amount, order_date, status) VALUES
(1, 1500, '2025-01-10', 'Pending'), 
(2, 500, '2025-01-12', 'Shipped'), 
(1, 3000, '2025-02-05', 'Shipped'),
(3, 8000, '2025-02-10', 'Pending'), 
(4, 1000, '2025-02-15', 'Pending'); 

CREATE VIEW v_revenue_by_region AS
SELECT 
    c.region, 
    SUM(o.total_amount) AS total_revenue
FROM 
    customer c
JOIN 
    orders o ON c.customer_id = o.customer_id
GROUP BY 
    c.region;

SELECT * FROM v_revenue_by_region
ORDER BY 
    total_revenue DESC 
LIMIT 3; 

CREATE VIEW v_pending_orders AS
SELECT 
    order_id, 
    customer_id, 
    total_amount, 
    order_date,
    status
FROM 
    orders
WHERE 
    status = 'Pending';

DROP VIEW v_pending_orders;

CREATE VIEW v_pending_orders AS
SELECT 
    order_id, 
    customer_id, 
    total_amount, 
    order_date,
    status
FROM 
    orders
WHERE 
    status = 'Pending'
WITH CHECK OPTION;

UPDATE v_pending_orders
SET status = 'Shipped'
WHERE order_id = 1;

CREATE VIEW v_above_avg AS
SELECT 
    region,
    total_revenue
FROM 
    v_revenue_by_region
WHERE 
    total_revenue > (
        SELECT AVG(total_revenue) 
        FROM v_revenue_by_region
);

SELECT * FROM v_above_avg;