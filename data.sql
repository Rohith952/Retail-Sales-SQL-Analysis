USE retail_analysis;

INSERT INTO customers VALUES
(1, 'Rohith Sharma', 'North'),
(2, 'Ananya Patel', 'West'),
(3, 'Vikram Singh', 'South'),
(4, 'Neha Kapoor', 'East'),
(5, 'Arjun Mehta', 'North');

INSERT INTO products VALUES
(101, 'Laptop', 'Electronics', 60000),
(102, 'Phone', 'Electronics', 30000),
(103, 'Headphones', 'Accessories', 2000),
(104, 'Shoes', 'Fashion', 4000),
(105, 'Watch', 'Fashion', 8000);

INSERT INTO orders VALUES
(1001, 1, 101, '2024-01-15', 1),
(1002, 2, 102, '2024-01-18', 2),
(1003, 3, 103, '2024-02-10', 3),
(1004, 1, 104, '2024-02-15', 1),
(1005, 4, 101, '2024-03-01', 1),
(1006, 5, 105, '2024-03-05', 2),
(1007, 2, 103, '2024-03-15', 1),
(1008, 1, 102, '2024-04-01', 1);
