-- Customers Table
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY IDENTITY(1,1),
    name_id VARCHAR(50),
    phone VARCHAR(20),
    email VARCHAR(50),
    created_at DATETIME DEFAULT GETDATE()
);

-- Employees Table
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY IDENTITY(1,1),
    name VARCHAR(50),
    role VARCHAR(50),
    phone VARCHAR(20),
    hire_date DATE
);
