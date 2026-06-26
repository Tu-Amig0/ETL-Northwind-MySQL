-- ETL: Para Cargar dimension Suppliers
INSERT INTO DW_Northwind.suppliers (SupplierID, CompanyName, Country)
SELECT 
    id,
    company,
    country_region
FROM northwind.suppliers;