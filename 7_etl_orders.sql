-- ETL: Para Cargar tabla de hechos Orders
INSERT INTO DW_Northwind.orders (ProductID, CustomerID, EmployeeID, SupplierID, TimeID, Price, Amount)
SELECT
    od.product_id,
    o.customer_id,
    o.employee_id,
    CAST(SUBSTRING_INDEX(p.supplier_ids, ';', 1) AS UNSIGNED),
    t.ID,
    od.unit_price,
    od.quantity
FROM northwind.orders o
INNER JOIN northwind.order_details od ON o.id = od.order_id
INNER JOIN northwind.products p       ON od.product_id = p.id
INNER JOIN DW_Northwind.time t        ON DATE(t.Date) = DATE(o.order_date)
WHERE o.customer_id IS NOT NULL
  AND o.employee_id IS NOT NULL
  AND p.supplier_ids IS NOT NULL;