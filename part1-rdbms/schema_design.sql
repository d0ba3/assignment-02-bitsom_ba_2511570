CREATE TABLE Customers (
    customer_id VARCHAR(10) PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    customer_email VARCHAR(100) NOT NULL,
    customer_city VARCHAR(50) NOT NULL
);

CREATE TABLE Products (
    product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL
);

CREATE TABLE Sales_Reps (
    sales_rep_id VARCHAR(10) PRIMARY KEY,
    sales_rep_name VARCHAR(100) NOT NULL
);

CREATE TABLE Orders (
    order_id VARCHAR(10) PRIMARY KEY,
    order_date DATE NOT NULL,
    customer_id VARCHAR(10) NOT NULL,
    sales_rep_id VARCHAR(10) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (sales_rep_id) REFERENCES Sales_Reps(sales_rep_id)
);

CREATE TABLE Order_Items (
    order_id VARCHAR(10),
    product_id VARCHAR(10),
    quantity INT NOT NULL,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);


INSERT INTO Customers VALUES
('C001', 'Rahul Sharma', 'rahul@email.com', 'Delhi'),
('C002', 'Anita Verma', 'anita@email.com', 'Mumbai'),
('C003', 'Vikas Singh', 'vikas@email.com', 'Pune'),
('C004', 'Sneha Iyer', 'sneha@email.com', 'Chennai'),
('C006', 'Neha Gupta', 'neha@email.com', 'Delhi');

INSERT INTO Products VALUES
('P001', 'Laptop', 'Electronics', 55000),
('P002', 'Phone', 'Electronics', 20000),
('P003', 'Tablet', 'Electronics', 30000),
('P004', 'Headphones', 'Accessories', 2000),
('P005', 'Keyboard', 'Accessories', 1500);

INSERT INTO Sales_Reps VALUES
('S001', 'Amit'),
('S002', 'Priya'),
('S003', 'Rohit'),
('S004', 'Kiran'),
('S005', 'Meena');

INSERT INTO Orders VALUES
('O001', '2024-01-10', 'C001', 'S001'),
('O002', '2024-01-11', 'C002', 'S002'),
('O003', '2024-01-12', 'C003', 'S003'),
('O004', '2024-01-13', 'C004', 'S004'),
('O005', '2024-01-14', 'C006', 'S005');

INSERT INTO Order_Items VALUES
('O001', 'P001', 1),
('O002', 'P002', 2),
('O003', 'P003', 1),
('O004', 'P004', 3),
('O005', 'P005', 2);