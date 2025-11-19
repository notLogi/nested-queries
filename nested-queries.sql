USE northwind;
SELECT * FROM orders;
-- 1
SELECT ProductName FROM products
WHERE UnitPrice = (SELECT MAX(UnitPrice) FROM products);

-- 2
SELECT OrderID, ShipName, ShipAddress FROM orders
WHERE ShipVia = (SELECT ShipperID FROM shippers 
					WHERE CompanyName = "Federal Shipping");
                    
-- 3
SELECT OrderID FROM `order details`
WHERE ProductID IN (SELECT ProductID FROM products 
				WHERE ProductName = "Sasquatch Ale");

-- 4
SELECT LastName, FirstName FROM employees
WHERE employeeID = (SELECT employeeID FROM orders
				WHERE OrderID = 10266);
                
-- 5
SELECT ContactName FROM customers 
WHERE customerID = (SELECT customerID FROM orders
				WHERE OrderID = 10266);