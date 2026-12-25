-- INSERT
select * from Categories;
-- Q1. Insert a new category called 'Electronics'.
insert into categories(CategoryName,Description)
values("Electronics","Electronic Devices");



-- Q2. Insert a new supplier named 'Tech Supplies' from Germany.
insert into  Suppliers(SupplierID,SupplierName,
ContactName,Address,City,PostalCode,Country,Phone)
values(31,"Tech Supplies","null","null","null","null","Germany","null");

select * from suppliers where SupplierID=31;

-- Q3. Insert a new order for customer Alfreds Futterkiste handled by employee 1.

insert into Orders(OrderID,CustomerID,EmployeeID,OrderDate,ShipperID)
values(10445,
(select CustomerID from Customer where CustomerName = "Alfreds Futterkiste"),
1,curdate(),3);

select * from Orders where  OrderID = 10445;

-- UPDATE

-- Q4. Update the country of customer 'Around the Horn' to 'Sweden'.
update Customers
set Country ="Sweden",City  ="Stockholm"
where CustomerName = "Around the Horn" and CustomerID = 4;

select CustomerID,CustomerName,City,Country
from Customers where customerID=4;

-- Q5. Increase the price of all products in the Dairy Products category by 100%.

update Products
set Price =Price*2
where CategoryID = 
(select CategoryID from Categories
where CAtegoryName= "Dairy Products");

select ProductID,ProductName,Price from Products where CategoryID =4;
-- DELETE

-- Q6. Delete the category 'Electronics'.
set sql_safe_updates = 0;
delete from Categories
where CategoryName ="Electronics";
select * from Company.Categories;



-- Q7. Delete orders for CustomerID = 69.
select CustomerID,CustomerName,City,Country
from Customers where CustomerID = 69;


select o.OrderID,o.OrderDate,count(od.OrderDetailID)as DetailRows
from Orders  o 
join OrderDetails od on  od.OrderID = o.OrderID
where o.CustomerID = 69
group by o.OrderID,o.OrderDate;

delete od from OrderDetails od
join Orders o on o.OrderID = o.OrderID
where o.CustomerID = 69;

delete from Orders where CustomerID = 69;

delete from Customers where CustomerID = 69;


