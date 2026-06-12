create database ducatTest;
use ducatTest;


CREATE TABLE Departments(
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    location VARCHAR(50)
);
INSERT INTO Departments VALUES
(1,'Engineering','Delhi'),
(2,'Sales','Mumbai'),
(3,'HR','Bangalore'),
(4,'Finance','Pune'),
(5,'Marketing','Hyderabad');

insert into Departments values (6,'Banking','Ludiana');
CREATE TABLE Employees(
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100),
    dept_id INT,
    manager_id INT,
    salary INT,
    joining_date DATE,
    city VARCHAR(50),
    FOREIGN KEY(dept_id) REFERENCES Departments(dept_id)
);

INSERT INTO Employees VALUES
(101,'Aman',1,NULL,90000,'2020-01-10','Delhi'),
(102,'Rohit',1,101,70000,'2021-03-15','Delhi'),
(103,'Priya',2,101,65000,'2022-06-20','Mumbai'),
(104,'Neha',3,101,60000,'2021-09-11','Bangalore'),
(105,'Vikas',2,103,55000,'2023-02-10','Mumbai'),
(106,'Anjali',4,101,75000,'2020-11-15','Pune'),
(107,'Karan',5,101,68000,'2022-08-18','Hyderabad'),
(108,'Simran',1,102,72000,'2023-04-22','Delhi'),
(109,'Raj',2,103,50000,'2024-01-05','Mumbai'),
(110,'Pooja',5,107,62000,'2024-02-01','Hyderabad');

CREATE TABLE Customers(
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    signup_date DATE
);

CREATE TABLE Products(
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

INSERT INTO Products VALUES
(1,'Laptop','Electronics',60000),
(2,'Mobile','Electronics',25000),
(3,'Headphones','Accessories',3000),
(4,'Keyboard','Accessories',1500),
(5,'Monitor','Electronics',12000);


CREATE TABLE Orders(
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY(customer_id) REFERENCES Customers(customer_id)
); 


INSERT INTO Orders VALUES
(1001,1,'2024-01-10',60000),
(1002,2,'2024-01-15',28000),
(1003,3,'2024-02-01',12000),
(1004,1,'2024-02-10',1500),
(1005,4,'2024-02-12',25000),
(1006,5,'2024-03-01',63000);


CREATE TABLE Order_Items(
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY(order_id) REFERENCES Orders(order_id),
    FOREIGN KEY(product_id) REFERENCES Products(product_id)
);

INSERT INTO Order_Items VALUES
(1,1001,1,1),
(2,1002,2,1),
(3,1002,3,1),
(4,1003,5,1),
(5,1004,4,1),
(6,1005,2,1),
(7,1006,1,1),
(8,1006,3,1);

CREATE TABLE Projects(
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100),
    budget INT,
    dept_id INT
);

INSERT INTO Projects VALUES
(1,'AI Platform',500000,1),
(2,'CRM Upgrade',300000,2),
(3,'Recruitment Portal',200000,3),
(4,'Finance Dashboard',250000,4),
(5,'Marketing Automation',350000,5);

CREATE TABLE Employee_Projects(
    emp_id INT,
    project_id INT
);

INSERT INTO Employee_Projects VALUES
(101,1),
(102,1),
(103,2),
(104,3),
(105,2),
(106,4),
(107,5),
(108,1),
(109,2),
(110,5);