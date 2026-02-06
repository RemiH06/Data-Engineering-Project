CREATE OR REPLACE TABLE SNOWFLAKE_LEARNING_DB.SQL_HLR.dim_customer (
    customer_id INT,
    customer_name STRING,
    country STRING,
    customer_segment STRING
);

INSERT INTO SNOWFLAKE_LEARNING_DB.SQL_HLR.dim_customer VALUES
(1, 'Alice', 'Canada', 'Retail'),
(2, 'Bob', 'Canada', 'Corporate'),
(3, 'Carlos', 'Mexico', 'Retail'),
(4, 'Diana', 'USA', 'Corporate'),
(5, 'Eva', 'USA', 'Retail'),
(6, 'Frank', 'USA', 'SMB'),
(7, 'Grace', 'Canada', 'SMB'),
(8, 'Hector', 'Mexico', 'Corporate'),
(9, 'Irene', 'USA', 'Retail'),
(10, 'Jorge', 'Mexico', 'SMB');

CREATE OR REPLACE TABLE SNOWFLAKE_LEARNING_DB.SQL_HLR.dim_product (
    product_id INT,
    product_name STRING,
    category STRING,
    parent_product_id INT
);

INSERT INTO SNOWFLAKE_LEARNING_DB.SQL_HLR.dim_product VALUES
-- Categories
(1, 'Electronics', 'Category', NULL),
(2, 'Furniture', 'Category', NULL),

-- Subcategories
(3, 'Laptops', 'Subcategory', 1),
(4, 'Phones', 'Subcategory', 1),
(5, 'Chairs', 'Subcategory', 2),

-- Products
(6, 'MacBook Pro', 'Product', 3),
(7, 'ThinkPad', 'Product', 3),
(8, 'iPhone', 'Product', 4),
(9, 'Office Chair', 'Product', 5);

CREATE OR REPLACE TABLE SNOWFLAKE_LEARNING_DB.SQL_HLR.fact_sales (
    sale_id INT,
    customer_id INT,
    product_id INT,
    sale_date DATE,
    quantity INT,
    unit_price NUMBER(10,2)
);

INSERT INTO SNOWFLAKE_LEARNING_DB.SQL_HLR.fact_sales VALUES
(1001, 1, 6, '2025-01-01', 1, 2500),
(1002, 2, 7, '2025-01-02', 2, 1800),
(1003, 3, 8, '2025-01-03', 1, 1200),
(1004, 4, 9, '2025-01-04', 3, 300),
(1005, 5, 6, '2025-01-05', 1, 2500),
(1006, 6, 7, '2025-01-06', 2, 1800),
(1007, 7, 8, '2025-01-07', 1, 1200),
(1008, 8, 9, '2025-01-08', 4, 300),
(1009, 9, 6, '2025-01-09', 2, 2500),
(1010, 10, 7, '2025-01-10', 1, 1800),
(1011, 1, 8, '2025-01-11', 3, 1200),
(1012, 2, 9, '2025-01-12', 2, 300),
(1013, 3, 6, '2025-01-13', 1, 2500),
(1014, 4, 7, '2025-01-14', 2, 1800),
(1015, 5, 8, '2025-01-15', 1, 1200),
(1016, 6, 9, '2025-01-16', 5, 300),
(1017, 7, 6, '2025-01-17', 1, 2500),
(1018, 8, 7, '2025-01-18', 2, 1800),
(1019, 9, 8, '2025-01-19', 2, 1200),
(1020, 10, 9, '2025-01-20', 3, 300),
(1021, 1, 7, '2025-01-21', 2, 1800),
(1022, 2, 6, '2025-01-22', 1, 2500),
(1023, 3, 9, '2025-01-23', 4, 300),
(1024, 4, 8, '2025-01-24', 2, 1200),
(1025, 5, 7, '2025-01-25', 1, 1800),
(1026, 6, 6, '2025-01-26', 1, 2500),
(1027, 7, 9, '2025-01-27', 2, 300),
(1028, 8, 8, '2025-01-28', 1, 1200),
(1029, 9, 7, '2025-01-29', 3, 1800),
(1030, 10, 6, '2025-01-30', 2, 2500),
(1031, 1, 9, '2025-02-01', 4, 300),
(1032, 2, 8, '2025-02-02', 1, 1200),
(1033, 3, 7, '2025-02-03', 2, 1800),
(1034, 4, 6, '2025-02-04', 1, 2500),
(1035, 5, 9, '2025-02-05', 3, 300),
(1036, 6, 8, '2025-02-06', 2, 1200),
(1037, 7, 7, '2025-02-07', 1, 1800),
(1038, 8, 6, '2025-02-08', 1, 2500),
(1039, 9, 9, '2025-02-09', 5, 300),
(1040, 10, 8, '2025-02-10', 2, 1200);
-- -------------------------------------------
-- FAANG Challenge

CREATE OR REPLACE TABLE SNOWFLAKE_LEARNING_DB.SQL_FAANG.employees (
    employee_id INT,
    department STRING,
    salary NUMBER(10,2)
);


INSERT INTO SNOWFLAKE_LEARNING_DB.SQL_FAANG.employees VALUES
(1,  'Engineering', 120000),
(2,  'Engineering', 115000),
(3,  'Engineering', 115000),
(4,  'Engineering', 98000),
(5,  'Sales', 90000),
(6,  'Sales', 85000),
(7,  'Sales', 85000),
(8,  'HR', 75000),
(9,  'HR', 72000),
(10, 'Finance', 110000),
(11, 'Finance', 105000),
(12, 'Finance', 105000),
(13, 'Marketing', 88000),
(14, 'Marketing', 88000),
(15, 'Marketing', 82000);
