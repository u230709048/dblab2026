use company;
#1) Shows the customer locations.
CREATE VIEW view_customer_locations AS
select CustomerName, Country FROM Customers;

select * from view_customer_locations;


#2) Total quantity ordered for each product.
create VIEW view_product_sales AS
select  P.ProductName ,
	SUM(OD.Quantity) AS TotalQuantity
From OrderDetails OD
JOIN Products P ON OD.ProductId=P.ProductId
group by P.ProductName;

select *from view_product_sales

WHERE TotalQuantity < 159;


#3) Countries With the Most Customers.
CREATE VIEW view_customer_country_count AS
SELECT 
	Country,
	COUNT(*) AS TotalCustomers
FROM Customers
GROUP BY Country
ORDER BY TotalCustomers DESC;

SELECT * FROM view_customer_country_count ;




#4) Orders with Shipper Information.
CREATE VIEW view_order_shipper as

SELECT
	O.OrderID,
    O.OrderDate,
    C.CustomerName,
    S.ShipperName
FROM Orders O
JOIN Customers C ON O.CustomerId = C.CustomerId
JOIN Shippers S ON O.ShipperId = S.ShipperId;

SELECT ShipperName, count(*) AS OrderCount
FROM view_order_shipper
group by ShipperName
order by OrderCount DESC;


