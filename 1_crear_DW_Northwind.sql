
CREATE DATABASE DW_Northwind;
USE DW_Northwind;

-- Dimension: Products
CREATE TABLE Products (
    ProductID   INT PRIMARY KEY,
    ProductName VARCHAR(40) NOT NULL,
    Category    VARCHAR(40)
);

-- Dimension: Customers
CREATE TABLE Customers (
    CustomerID  INT PRIMARY KEY,
    CompanyName VARCHAR(40) NOT NULL,
    City        VARCHAR(15),
    Country     VARCHAR(15)
);

-- Dimension: Employees
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName  VARCHAR(10) NOT NULL,
    LastName   VARCHAR(20) NOT NULL,
    Reports    INT
);

-- Dimension: Suppliers
CREATE TABLE Suppliers (
    SupplierID  INT PRIMARY KEY,
    CompanyName VARCHAR(40) NOT NULL,
    Country     VARCHAR(15)
);

-- Dimension: Time
CREATE TABLE Time (
    ID    INT PRIMARY KEY AUTO_INCREMENT,
    Date  DATE NOT NULL,
    Year  INT NOT NULL,
    Month VARCHAR(20) NOT NULL,
    Day   INT NOT NULL
);

-- Tabla de hechos: Orders
CREATE TABLE Orders (
    ProductID  INT NOT NULL,
    CustomerID INT NOT NULL,
    EmployeeID INT NOT NULL,
    SupplierID INT NOT NULL,
    TimeID     INT NOT NULL,
    Price      FLOAT NOT NULL,
    Amount     INT,
    FOREIGN KEY (ProductID)  REFERENCES Products(ProductID),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID),
    FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID),
    FOREIGN KEY (TimeID)     REFERENCES Time(ID)
);