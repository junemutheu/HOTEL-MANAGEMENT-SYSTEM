USE [HOTEL MANAGEMENT]

CREATE TABLE Customers
(
    customer_id INT PRIMARY KEY ,
    name_id VARCHAR(50),
    phone VARCHAR(20),
    email VARCHAR(50),
    created_at DATETIME DEFAULT GETDATE()
);


CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    role VARCHAR(50), -- waiter, chef, manager
    phone VARCHAR(20),
    hire_date DATE
);


CREATE TABLE RestaurantTables (
    table_id INT PRIMARY KEY ,
    table_number INT UNIQUE NOT NULL,
    capacity INT NOT NULL,
    status VARCHAR(20) DEFAULT 'Available' -- Available/Occupied/Reserved
);

CREATE TABLE MenuItems (
    item_id INT PRIMARY KEY ,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(50), -- e.g., Drink, Main Course, Dessert
    price DECIMAL(10,2) NOT NULL,
);


CREATE TABLE Orders (
    order_id INT PRIMARY KEY ,
    customer_id INT,
    employee_id INT,
    table_id INT,
    order_date DATETIME DEFAULT GETDATE(),
    status VARCHAR(20) DEFAULT 'Pending', -- Pending/Served/Cancelled
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (employee_id) REFERENCES Employees(employee_id),
    FOREIGN KEY (table_id) REFERENCES RestaurantTables(table_id)
);

CREATE TABLE OrderDetails (
    order_detail_id INT PRIMARY KEY,
    order_id INT,
    item_id INT,
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (item_id) REFERENCES MenuItems(item_id)
);


CREATE TABLE Payments (
    payment_id INT PRIMARY KEY ,
    order_id INT,
    amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(50), -- Cash, Card, Mpesa etc.
    payment_date DATETIME DEFAULT 10-9-2025 ,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);