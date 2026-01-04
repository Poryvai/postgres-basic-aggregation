CREATE TABLE IF NOT EXISTS sales
(
 id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 week_day VARCHAR(20) NOT NULL,
 product VARCHAR(256) NOT NULL,
 price DECIMAL(10,2) NOT NULL,
 quantity INTEGER NOT NULL
);


INSERT INTO sales (week_day, product, price, quantity)
VALUES ('Mon', 'Laptop', 1000.00, 5),
       ('Mon', 'Phone', 700.00, 3),
	   ('Mon', 'Tablet', 500.00, 2),
	   ('Tue', 'Printer', 300.00, 4),
	   ('Tue', 'Phone', 600.00, 6),
	   ('Tue', 'Tablet', 450.00, 2),
	   ('Tue', 'Tablet', 350.00, 5),
	   ('Wed', 'Tablet', 500.00, 4),
	   ('Wed', 'Laptop', 1300.00, 4),
	   ('Wed', 'Printer', 300.00, 1),
	   ('Wed', 'Phone', 550.00, 8),
	   ('Thu', 'Phone', 700.00, 5),
	   ('Thu', 'Tablet', 850.00, 2),
	   ('Thu', 'Phone', 700.00, 3),
	   ('Fri', 'Laptop', 1000.00, 2),
	   ('Fri', 'Laptop', 1500.00, 1),
	   ('Fri', 'Tablet', 500.00, 2),
	   ('Fri', 'Phone', 950.00, 3);


SELECT * FROM sales;


SELECT * FROM sales
LIMIT 2;


SELECT SUM(price * quantity) AS "Total" FROM sales;


SELECT product AS "Product", SUM(quantity) AS "Total quantity", ROUND(AVG(price), 2) AS "Average price" FROM sales
GROUP BY product;
	   