-- ETL: Para Cargar dimension Products
INSERT INTO DW_Northwind.products (ProductID, ProductName, Category)
SELECT 
    id,
    product_name,
    category
FROM northwind.products;