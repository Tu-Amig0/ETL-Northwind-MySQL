-- ETL: Para Cargar dimension Time
INSERT INTO DW_Northwind.time (Date, Year, Month, Day)
SELECT DISTINCT
    DATE(order_date),
    YEAR(order_date),
    MONTHNAME(order_date),
    DAY(order_date)
FROM northwind.orders
WHERE order_date IS NOT NULL;