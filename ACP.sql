
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    export_country VARCHAR(50),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);


INSERT INTO customers VALUES (1, 'Amore Corp');       
INSERT INTO customers VALUES (2, 'Andorra Ltd');      
INSERT INTO customers VALUES (3, 'Alex Smith');      
INSERT INTO customers VALUES (4, 'Fedora Org');      


INSERT INTO products VALUES (101, 'Wireless Mouse', 'Electronics');
INSERT INTO products VALUES (102, 'Mechanical Keyboard', 'Electronics');
INSERT INTO products VALUES (103, 'Ergonomic Desk', 'Furniture');

INSERT INTO orders VALUES (10, 1, 101, 'Germany');  
INSERT INTO orders VALUES (11, 1, 102, 'France');    
INSERT INTO orders VALUES (12, 2, 103, 'Canada');    
INSERT INTO orders VALUES (13, 3, 101, 'USA');      


SELECT 
    c.customer_id,
    c.customer_name,
    p.product_name,
    p.category AS product_category,
    o.export_country
FROM 
    customers c
JOIN 
    orders o ON c.customer_id = o.customer_id
JOIN 
    products p ON o.product_id = p.product_id
WHERE 
    c.customer_name LIKE 'A%'          -- Starts with 'A'
    AND c.customer_name LIKE '%or%';   -- Contains 'or'
