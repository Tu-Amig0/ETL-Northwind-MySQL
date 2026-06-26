-- ETL: Para Cargar dimension Employees
INSERT INTO DW_Northwind.employees (EmployeeID, FirstName, LastName)
SELECT 
    id,
    first_name,
    last_name
FROM northwind.employees;