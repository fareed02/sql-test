USE NEXT_COLA_OLTP;
GO

--Q1. List top 5 customers by total order amount.
--Retrieve the top 5 customers who have spent the most across all sales orders. Show CustomerID, CustomerName, and TotalSpent.

select 
 c.CustomerID,
 c.Name,
  sum(o.TotalAmount) as Totalspent
from dbo.Customer c
inner join dbo.SalesOrder o
on c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.Name
ORDER BY TotalSpent DESC;


--Q2. Find the number of products supplied by each supplier.
--Display SupplierID, SupplierName, and ProductCount. Only include suppliers that have more than 10 products.

SELECT 
  s.SupplierID, s.Name,
  sum(p.CategoryID) as ProductCount

from dbo.supplier s
inner join dbo.product p
on s.supplierID = p.CategoryID
Group by s.supplierID, s.Name
Having 
  sum(p.CategoryID) > 10

--Q3. Identify products that have been ordered but never returned.
--Show ProductID, ProductName, and total order quantity.

	select 
	p.productID,
	p.name
	--sum(quantity) as TotlaOrderQuantity

	from dbo.product p
inner join dbo.salesorderdetail sd
on p.productID = sd.productID
group by TotlaOrderQuantity


--Q4. For each category, find the most expensive product.
--Display CategoryID, CategoryName, ProductName, and Price. Use a subquery to get the max price per category.


SELECT 
    c.CategoryID,
    c.Name,
    p.Name,
    p.Price
FROM dbo.Category c
INNER JOIN dbo.Product p
    ON c.CategoryID = p.CategoryID
WHERE p.Price = (
    SELECT MAX(p2.Price)
    FROM dbo.Product p2
    WHERE p2.CategoryID = c.CategoryID
);


--Q5. List all sales orders with customer name, product name, category, and supplier.
--For each sales order, display:
--OrderID, CustomerName, ProductName, CategoryName, SupplierName, and Quantity.

select 
c.customerID as CustomerName,
p.productID as ProductName,
cat.CategoryID as CategoryName,
s.SupplierId as SupplierName
from dbo.salesorder so
inner join dbo.customer c
on c.cutomerID = so.customerID


SELECT 
    o.OrderID,
    c.Name AS CustomerName,
    p.Name,
    cat.Name,
    s.Name,
    od.Quantity
FROM dbo.SalesOrder o
INNER JOIN dbo.Customer c 
    ON o.CustomerID = c.CustomerID
INNER JOIN dbo.SalesOrderDetail od
    ON o.OrderID = od.OrderID
INNER JOIN dbo.Product p
    ON od.ProductID = p.ProductID
INNER JOIN dbo.Category cat
    ON p.CategoryID = cat.CategoryID
INNER JOIN dbo.Supplier s
    ON p.SupplierID = s.SupplierID
ORDER BY o.SalesOrderID;

--Q6. Find all shipments with details of warehouse, manager, and products shipped.
--Display:
--ShipmentID, WarehouseName, ManagerName, ProductName, QuantityShipped, and TrackingNumber.

SELECT 
    sh.ShipmentID,
    w.warehouseID,
    e.Name,
    p.Name,
    sd.quantity as  QuantityShipped,
    sh.TrackingNumber
FROM dbo.Shipment sh
INNER JOIN dbo.Warehouse w
    ON sh.WarehouseID = w.WarehouseID
INNER JOIN dbo.employee e
    ON w.ManagerID = e.ManagerID
INNER JOIN dbo.ShipmentDetail sd
    ON sh.ShipmentID = sd.ShipmentID
INNER JOIN dbo.Product p
    ON sd.ProductID = p.ProductID
ORDER BY sh.ShipmentID;


--Q7. Find the top 3 highest-value orders per customer using RANK(). Display CustomerID, CustomerName, OrderID, and TotalAmount.

WITH RankedOrders AS (
    SELECT 
        c.CustomerID,
        c.Name AS CustomerName,
        o. OrderID,
        o.TotalAmount,
        RANK() OVER (
            PARTITION BY c.CustomerID 
            ORDER BY o.TotalAmount DESC
        ) AS OrderRank
    FROM dbo.Customer c
    INNER JOIN dbo.SalesOrder o
        ON c.CustomerID = o.CustomerID
)
SELECT 
    CustomerID,
    CustomerName,
    OrderID,
    TotalAmount
FROM RankedOrders
WHERE OrderRank = 3
ORDER BY CustomerID, TotalAmount DESC;

--Q8. For each product, show its sales history with the previous and next sales quantities (based on order date). Display ProductID, ProductName, OrderID, OrderDate, Quantity, PrevQuantity, and NextQuantity.



--Q9. Create a view named vw_CustomerOrderSummary that shows for each customer:
--CustomerID, CustomerName, TotalOrders, TotalAmountSpent, and LastOrderDate.

CREATE VIEW vw_CustomerOrderSummary AS
SELECT 
    c.CustomerID,
    c.Name AS CustomerName,
    COUNT(o.OrderID) AS TotalOrders,
    SUM(o.TotalAmount) AS TotalAmountSpent,
    MAX(o.OrderDate) AS LastOrderDate
FROM dbo.Customer c
LEFT JOIN dbo.SalesOrder o
    ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.Name;

SELECT * 
FROM vw_CustomerOrderSummary;

--Q10. Write a stored procedure sp_GetSupplierSales that takes a SupplierID as input and returns the total sales amount for all products supplied by that supplier.

CREATE PROCEDURE sp_GetSupplierSales(@SupplierID as decimal)
AS
BEGIN

    SELECT 
        SupplierID,
        Name as supplierName,
        SUM(od.Quantity * od.UnitPrice) AS TotalSalesAmount
from dbo.supplier

   
END;


and returns the total sales amount for all products supplied by that supplier.


select * 
from supplier














from dbo.customer c









































