-- Script Limpieza para borrar datos antes de recargar
USE DW_Northwind;
SET FOREIGN_KEY_CHECKS = 0;
DELETE FROM orders;
DELETE FROM time;
DELETE FROM products;
DELETE FROM customers;
DELETE FROM employees;
DELETE FROM suppliers;
SET FOREIGN_KEY_CHECKS = 1;