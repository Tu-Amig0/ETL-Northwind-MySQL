-- ETL: Para Cargar dimension Customers
ALTER TABLE DW_Northwind.orders DROP FOREIGN KEY orders_ibfk_2;

ALTER TABLE DW_Northwind.customers MODIFY CustomerID INT;

ALTER TABLE DW_Northwind.orders MODIFY CustomerID INT;

ALTER TABLE DW_Northwind.orders ADD FOREIGN KEY (CustomerID) REFERENCES customers(CustomerID);

INSERT INTO DW_Northwind.customers (CustomerID, CompanyName, City, Country)
SELECT 
    id,
    company,
    city,
    country_region
FROM northwind.customers;