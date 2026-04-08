USE FoodDeliveryy;
GO
create table Customers (
    CustomerID INT PRIMARY KEY,
    Name NVARCHAR(50)

);


-- جدول الطلبات
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    RestaurantID INT
);

-- جدول الأصناف
CREATE TABLE MenuItems (
    MenuItemID INT PRIMARY KEY,
    ItemName NVARCHAR(50),
    Price DECIMAL(5,2)
);

-- جدول تفاصيل الطلب
CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    MenuItemID INT,
    Quantity INT
);


-- Customers
INSERT INTO Customers VALUES
(1, 'Aya'),
(2, 'Ali'),
(3, 'Omar'); -- Omar ما عنده طلبات

-- Orders
INSERT INTO Orders VALUES
(101, 1, 1),
(102, 1, 2),
(103, 2, 1);

-- MenuItems
INSERT INTO MenuItems VALUES
(1, 'Pizza', 5.00),
(2, 'Burger', 3.00),
(3, 'Pasta', 4.00); -- Pasta ما انطلبت

-- OrderDetails
INSERT INTO OrderDetails VALUES
(1, 101, 1, 2), -- Pizza
(2, 101, 2, 1), -- Burger
(3, 102, 1, 1),
(4, 103, 2, 3);


-- Q1: اعرض كل العملاء مع طلباتهم (حتى لو العميل ما عنده طلب)
SELECT c.Name, o.OrderID
FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID;

-- Q2: اعرض فقط العملاء اللي عندهم طلبات (استبعد اللي ما طلبوا)
SELECT c.Name, o.OrderID
FROM Customers c
INNER JOIN Orders o
ON c.CustomerID = o.CustomerID;


-- Q3: اعرض الأصناف اللي ما انطلبت أبداً
SELECT m.ItemName
FROM MenuItems m
LEFT JOIN OrderDetails od
ON m.MenuItemID = od.MenuItemID
WHERE od.OrderID IS NULL;



-- Q4: عدل الاستعلام ليعرض كل العملاء (حتى اللي ما عندهم طلبات)
SELECT c.Name, o.OrderID
FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID;


-- Q5: اعرض تفاصيل الطلب كاملة (عميل + طلب + صنف + كمية + السعر الكلي)
SELECT c.Name,
       o.OrderID,
       m.ItemName,
       od.Quantity,
       (m.Price * od.Quantity) AS TotalPrice
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
INNER JOIN OrderDetails od ON o.OrderID = od.OrderID
INNER JOIN MenuItems m ON od.MenuItemID = m.MenuItemID;


-- Q6: اعثر على الصنف الأكثر طلبًا (أعلى مجموع كمية)
SELECT TOP 1 m.ItemName,
       SUM(od.Quantity) AS TotalOrdered
FROM MenuItems m
INNER JOIN OrderDetails od
ON m.MenuItemID = od.MenuItemID
GROUP BY m.ItemName
ORDER BY TotalOrdered DESC;


-- Q7: اعرض العملاء اللي طلبوا من أكثر من مطعم
SELECT c.Name,
       COUNT(DISTINCT o.RestaurantID) AS NumRestaurants
FROM Customers c
INNER JOIN Orders o
ON c.CustomerID = o.CustomerID
GROUP BY c.Name
HAVING COUNT(DISTINCT o.RestaurantID) > 1;