-- Customers Table
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL
);

-- Products Table
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL
);

-- Sales Representatives Table
CREATE TABLE SalesReps (
    sales_rep_id INT PRIMARY KEY,
    sales_rep_name VARCHAR(100) NOT NULL
);

-- Orders Table
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    sales_rep_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (sales_rep_id) REFERENCES SalesReps(sales_rep_id)
);

-- Order Details Table
CREATE TABLE OrderDetails (
    order_detail_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- Sample Inserts

INSERT INTO Customers VALUES
(1, 'Rahul Sharma', 'Mumbai'),
(2, 'Anita Singh', 'Delhi'),
(3, 'Vikram Patel', 'Mumbai'),
(4, 'Sneha Iyer', 'Chennai'),
(5, 'Amit Das', 'Kolkata');

INSERT INTO Products VALUES
(1, 'Laptop', 50000),
(2, 'Phone', 20000),
(3, 'Tablet', 15000),
(4, 'Headphones', 2000),
(5, 'Keyboard', 1500);

INSERT INTO SalesReps VALUES
(1, 'Raj Verma'),
(2, 'Simran Kaur'),
(3, 'Arjun Mehta'),
(4, 'Neha Gupta'),
(5, 'Karan Shah');

INSERT INTO Orders VALUES
(101, 1, 1, '2024-01-01'),
(102, 2, 2, '2024-01-02'),
(103, 3, 3, '2024-01-03'),
(104, 4, 4, '2024-01-04'),
(105, 5, 5, '2024-01-05');

INSERT INTO OrderDetails VALUES
(1, 101, 1, 1),
(2, 102, 2, 2),
(3, 103, 3, 1),
(4, 104, 4, 5),
(5, 105, 5, 3);