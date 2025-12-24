-- ----------------------------------------------Suppliers--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------


CREATE TABLE suppliers(
supplier_id serial primary key,
supplier_name varchar(150) NOT NULL,
contact_person VARCHAR(100),
phone_number VARCHAR(20),
email VARCHAR(150) NOT NULL UNIQUE,
country VARCHAR(100) NOT NULL,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO suppliers VALUES
(1,'Supplier 1', 'Contact 1', '+91-9619-216739', 'supplier1@example.com', 'India', '2025-10-16 23:11:14'),
(2,'Supplier 2', 'Contact 2', '+91-8003-334053', 'supplier2@example.com', 'India', '2025-10-13 05:28:08'),
(3,'Supplier 3', 'Contact 3', '+91-9771-876646', 'supplier3@example.com', 'India', '2025-09-18 13:20:40'),
(4,'Supplier 4', 'Contact 4', '+91-7356-719176', 'supplier4@example.com', 'India', '2025-10-04 08:02:37'),
(5,'Supplier 5', 'Contact 5', '+91-7122-198246', 'supplier5@example.com', 'India', '2025-10-11 00:43:47');


select * from suppliers;





-- ------------------------------------------------Warehouses------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------


create table warehouses(
warehouse_id SERIAL PRIMARY KEY,
warehouse_name VARCHAR(150) NOT NULL,
city VARCHAR(100)NOT NULL,
state VARCHAR(100),
country VARCHAR(100) NOT NULL,
capacity_units INT NOT NULL,
created_at TIMESTAMP
)

INSERT INTO warehouses
(warehouse_name, city, state, country, capacity_units, created_at)
VALUES
('Warehouse 1', 'Pune', 'Maharashtra', 'India', 1000, '2025-10-15 11:16:55'),
('Warehouse 2', 'Mumbai', 'Maharashtra', 'India', 1500, '2025-10-31 12:45:59'),
('Warehouse 3', 'Nashik', 'Maharashtra', 'India', 1200, '2025-10-25 09:32:21'),
('Warehouse 4', 'Nagpur', 'Maharashtra', 'India', 1800, '2025-10-09 13:21:36'),
('Warehouse 5', 'Aurangabad', 'Maharashtra', 'India', 2000, '2025-10-19 01:10:29');

select * from warehouses;



-- -------------------------------------------------Customers-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------


create table customers(
customer_id SERIAL PRIMARY KEY,
customer_name VARCHAR(150) NOT NULL,
phone_number VARCHAR(20),
email VARCHAR(150) NOT NULL UNIQUE,
city VARCHAR(100),
country VARCHAR(100)NOT NULL,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
)

INSERT INTO customers
(customer_name, phone_number, email, city, country, created_at)
VALUES
('Customer 1', '+91-8839-717889', 'customer1@example.com', 'Pune', 'India', '2025-11-08 08:57:51'),
('Customer 2', '+91-7653-832052', 'customer2@example.com', 'Mumbai', 'India', '2025-11-02 20:48:45'),
('Customer 3', '+91-8138-263032', 'customer3@example.com', 'Thane', 'India', '2025-11-09 20:56:44'),
('Customer 4', '+91-7418-197251', 'customer4@example.com', 'Satara', 'India', '2025-11-04 05:40:46'),
('Customer 5', '+91-8470-988662', 'customer5@example.com', 'Kolhapur', 'India', '2025-11-04 11:13:11');

select * from customers;

-- -------------------------------------------------Purchase_Orders-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

CREATE TABLE purchase_orders(
po_id SERIAL PRIMARY KEY,
supplier_id INT NOT NULL,
po_date DATE NOT NULL,
expected_date DATE CHECK (expected_date IS NULL OR expected_date >= po_date),
status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
total_amount NUMERIC(12,2) NOT NULL DEFAULT 0.00  CHECK (total_amount >= 0),
FOREIGN KEY (supplier_id)
REFERENCES suppliers(supplier_id),
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO purchase_orders
(supplier_id, po_date, expected_date, status, total_amount, created_at)
VALUES
(1, '2025-11-18', '2025-11-21', 'Open', 12500.00, '2025-11-16 16:28:25'),
(2, '2025-11-09', '2025-11-13', 'Approved', 8900.50, '2025-11-22 06:19:54'),
(3, '2025-11-09', '2025-11-16', 'Received', 15420.75, '2025-11-17 10:40:52'),
(4, '2025-11-15', '2025-11-27', 'Closed', 6100.00, '2025-11-25 06:40:06'),
(5, '2025-11-25', '2025-12-08', 'Cancelled', 3000.25, '2025-11-24 22:39:52');


select * from purchase_orders;

-- --------------------------------------------------Purchase_Order_Items----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------


CREATE TABLE purchase_order_items(
po_item_id SERIAL PRIMARY KEY,
po_id INT NOT NULL,
product_id INT NOT NULL,
quantity INT NOT NULL DEFAULT 1 CHECK (quantity > 0),
unit_price NUMERIC(10,2) NOT NULL CHECK(unit_price >= 0),
CONSTRAINT uq_po_product UNIQUE (po_id, product_id),
FOREIGN KEY (po_id)
REFERENCES purchase_orders(po_id),
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO purchase_order_items
(po_id, product_id, quantity, unit_price, created_at)
VALUES
(1, 101, 10, 250.00, '2025-11-30 00:43:30'),
(1, 102, 5, 500.00, '2025-11-29 19:21:39'),
(2, 101, 12, 200.00, '2025-11-26 16:41:33'),
(3, 103, 7, 350.00, '2025-11-20 19:55:03'),
(4, 104, 3, 1000.00, '2025-11-28 19:43:22');


select * from purchase_order_items;

-- ----------------------------------------------------Inventory--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------


create table inventory(
inventory_id SERIAL PRIMARY KEY,
warehouse_id INT NOT NULL,
product_id INT NOT NULL,
quantity_on_hand INT NOT NULL DEFAULT 0 CHECK (quantity_on_hand >= 0) ,
reorder_level INT NOT NULL DEFAULT 10 CHECK (reorder_level >= 0),
last_updated TIMESTAMP,
CONSTRAINT uq_value UNIQUE(warehouse_id, product_id),
FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id)
)


INSERT INTO inventory
(warehouse_id, product_id, quantity_on_hand, reorder_level, last_updated)
VALUES
(1, 101, 50, 20, '2025-12-06 01:34:22'),
(2, 102, 30, 15, '2025-12-06 09:36:23'),
(3, 103, 70, 25, '2025-12-09 11:01:22'),
(4, 104, 20, 10, '2025-12-08 13:45:12'),
(5, 105, 90, 30, '2025-12-08 03:15:05');


select * from inventory;


-- -------------------------------------------------Sales_Orders-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------


create table sales_orders(
sales_order_id SERIAL PRIMARY KEY,
customer_id INT NOT NULL,
order_date DATE NOT NULL,
status VARCHAR(50) NOT NULL DEFAULT'PENDING',
total_amount NUMERIC(12,2) NOT NULL DEFAULT 0 CHECK (total_amount>=0),
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
)

INSERT INTO sales_orders
(customer_id, order_date, status, total_amount, created_at)
VALUES
(1, '2025-12-04', 'Pending',   3200.50, '2025-11-30 23:22:20'),
(2, '2025-12-01', 'Confirmed', 4500.00, '2025-11-26 01:12:17'),
(3, '2025-12-01', 'Shipped',   2100.75, '2025-12-03 07:09:51'),
(4, '2025-12-08', 'Delivered',  980.00, '2025-12-11 21:42:55'),
(5, '2025-12-05', 'Cancelled', 1500.00, '2025-12-05 06:47:27');

select * from sales_orders;

-- ---------------------------------------------------Sales_Order_Items---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------


create table sales_order_items(
so_item_id serial PRIMARY KEY,
sales_order_id int NOT NULL,
product_id int NOT NULL,
quantity int NOT NULL CHECK(quantity > 0),
unit_price NUMERIC(10,2)NOT NULL CHECK( unit_price >= 0),
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
CONSTRAINT QP_UNIQUE UNIQUE (sales_order_id, product_id),
FOREIGN KEY (sales_order_id) REFERENCES sales_orders(sales_order_id)
)

INSERT INTO sales_order_items
(sales_order_id, product_id, quantity, unit_price, created_at)
VALUES
(1, 101, 2, 1600.00, '2025-12-10 12:33:01'),
(1, 102, 1, 4500.00, '2025-12-09 01:27:33'),
(2, 103, 3, 700.25, '2025-12-03 15:01:27'),
(3, 104, 4, 245.00, '2025-12-07 09:47:43'),
(4, 105, 5, 300.00, '2025-12-07 03:59:56');

select * from sales_order_items;

-- -----------------------------------------------------------Shipments-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------


create table shipments(
shipment_id SERIAL PRIMARY KEY,
sales_order_id INT NOT NULL,
warehouse_id INT NOT NULL,
shipment_date DATE NOT NULL,
delivery_date DATE CHECK(delivery_date IS NULL OR delivery_date >= shipment_date),
shipment_status VARCHAR(50) NOT NULL DEFAULT 'CREATED',
tracking_number VARCHAR(100) UNIQUE,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY (sales_order_id) REFERENCES sales_orders(sales_order_id), 
FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id)
)

INSERT INTO shipments
(sales_order_id, warehouse_id, shipment_date, delivery_date, shipment_status, tracking_number, created_at)
VALUES
(1, 1, '2025-12-07', '2025-12-10', 'Processing', 'TRK10001', '2025-12-11 12:45:43'),
(2, 2, '2025-12-06', '2025-12-11', 'In Transit', 'TRK10002', '2025-12-05 17:36:07'),
(3, 2, '2025-12-06', '2025-12-13', ' ',  'TRK10003', '2025-12-10 01:12:56'),
(4, 3, '2025-12-10', '2025-12-19', 'Delayed',    'TRK10004', '2025-12-08 05:53:27'),
(5, 4, '2025-12-12', '2025-12-13', 'Returned',   'TRK10005', '2025-12-14 03:38:09');

TRUNCATE TABLE shipments
select * from shipments;


ASSIGNMENT 4

-- Q1: INNER JOIN
-- Show all purchase orders along with the supplier name who provided them.

SELECT p.po_id,p.po_date,p.status,s.supplier_name
FROM suppliers AS s
INNER JOIN purchase_orders AS p
ON s.supplier_id = p.supplier_id

-- Q2: LEFT JOIN
-- Show all customers and any sales orders they have placed. Include customers who have not placed any orders.

SELECT c.customer_name,s.sales_order_id,s.order_date
FROM customers AS c
LEFT JOIN sales_orders AS s
ON c.customer_id = s.customer_id

-- Q3: RIGHT JOIN
-- Show all sales orders and the name of the customer who placed them. Include orders even if customer info is missing.

SELECT s.sales_order_id, s.order_date, c.customer_name
FROM sales_orders AS s
RIGHT JOIN customers AS c
ON s.customer_id = c.customer_id

-- Q4: FULL OUTER JOIN
-- Show all suppliers and all warehouses together. Include suppliers without warehouses and warehouses without suppliers.

SELECT s.supplier_name ,w.warehouse_name
FROM suppliers AS s
FULL JOIN warehouses AS w
ON s.supplier_id = w.warehouse_id

-- Q5: INNER JOIN
-- Show each sales order along with its shipment details (shipment date and status).

SELECT s.sales_order_id, s.order_date, sh.shipment_date, sh.shipment_status
FROM sales_orders AS s
FULL JOIN shipments AS sh
ON s.sales_order_id = sh.sales_order_id

-- Q6: LEFT JOIN
-- Show all warehouses and the inventory stored in them. Include warehouses with no inventory.

SELECT w.warehouse_name, i.product_id, i.quantity_on_hand
FROM warehouses AS w
LEFT JOIN inventory AS i
ON w.warehouse_id = i.warehouse_id

-- Q7: FULL OUTER JOIN
-- Show all purchase orders and all purchase order items together. Include orders without items and items without orders.

SELECT p.po_id, po.po_item_id
FROM purchase_orders AS p
FULL JOIN purchase_order_items AS po
ON p.po_id = po.po_id

-- Q8: INNER JOIN
-- Show each customer along with the products they ordered and the quantity.

SELECT c.customer_name, po.product_id, po.quantity
FROM customers AS c
INNER JOIN purchase_order_items AS po
ON c.customer_id = po.product_id

-- Q9: LEFT JOIN
-- Show all suppliers and the purchase orders linked to them. Include suppliers with no purchase orders.

SELECT s.supplier_name, p.po_id, p.status
FROM suppliers AS s
LEFT JOIN purchase_orders AS p
ON s.supplier_id = p.supplier_id

-- Q10: RIGHT JOIN
-- Show all warehouses and any inventory linked to them. Include warehouses even if inventory is missing.

SELECT w.warehouse_name, i.product_id
FROM warehouses AS w
RIGHT JOIN inventory AS i
ON w.warehouse_id = i.warehouse_id

-- Q11: FULL OUTER JOIN
-- Show all customers and all suppliers together. Include unmatched rows from both sides.

SELECT c.customer_name, s.supplier_name
FROM customers AS c
FULL JOIN suppliers AS s
ON c.customer_id= s.supplier_id

-- Q12: INNER JOIN
-- Show all shipments along with the warehouse name from which they were shipped.

SELECT s.shipment_id, w.warehouse_name, s.shipment_status
FROM shipments AS s
INNER JOIN warehouses AS w
ON s.warehouse_id = w.warehouse_id

-- Q13: LEFT JOIN
-- Show all sales orders and their shipment dates. Include orders that have not been shipped yet.

SELECT s.sales_order_id, sh.shipment_date
FROM sales_orders AS s
LEFT JOIN shipments AS sh
ON s.sales_order_id = sh.sales_order_id

-- Q14: RIGHT JOIN
-- Show all purchase orders and the supplier names. Include orders even if supplier info is missing.

SELECT p.po_id, s.supplier_name
FROM purchase_orders AS p
RIGHT JOIN suppliers AS s
ON p.supplier_id = s.supplier_id


-- Q15: FULL OUTER JOIN
-- Show all sales orders and all purchase orders together. Include unmatched rows from both sides.

SELECT s.sales_order_id, p.po_id
FROM sales_orders AS s
FULL JOIN purchase_orders AS p
ON s.sales_order_id= p.po_id

-- Q16: INNER JOIN
-- Show inventory details along with the purchase order item price for the same product.

SELECT i.product_id, w.unit_price
FROM inventory AS i
INNER JOIN purchase_order_items AS w
ON i.product_id = w.product_id

-- Q17: LEFT JOIN
-- Show all customers and the shipment status of their orders. Include customers without shipments

SELECT c.customer_name, sh.shipment_status
FROM customers AS c
LEFT JOIN shipments AS sh
ON c.customer_id = sh.sales_order_id

-- Q18: RIGHT JOIN
-- Show all warehouses and the shipment status of orders shipped from them. Include warehouses with no shipments.

SELECT w.warehouse_name, s.shipment_status
FROM warehouses AS w
RIGHT JOIN shipments AS s
ON w.warehouse_id = s.warehouse_id

-- Q19: FULL OUTER JOIN
-- Show all inventory items and all sales order items together. Include unmatched rows from both sides.

SELECT i.product_id, s.quantity
FROM inventory AS i
FULL JOIN sales_order_items AS s
ON i.product_id= s.product_id

-- Q20: INNER JOIN
-- Show all purchase order items along with the purchase order details (order date and status).

SELECT p.po_item_id, po.po_id, po.po_date, po.status
FROM purchase_order_items AS p
INNER JOIN purchase_orders AS po
ON p.po_id = po.po_id

