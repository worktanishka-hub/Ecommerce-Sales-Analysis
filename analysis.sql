
SELECT
    Category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM Orders
GROUP BY Category
ORDER BY Total_Sales DESC;



SELECT
    Region,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM Orders
WHERE Region IS NOT NULL
GROUP BY Region
ORDER BY Total_Sales DESC;



SELECT
    "Product Name",
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM Orders
WHERE "Product Name" IS NOT NULL
GROUP BY "Product Name"
ORDER BY Total_Sales DESC
LIMIT 10;



SELECT
    "Customer Name",
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    COUNT(DISTINCT "Order ID") AS Total_Orders
FROM Orders
WHERE "Customer Name" IS NOT NULL
GROUP BY "Customer Name"
ORDER BY Total_Sales DESC
LIMIT 10;



SELECT
    strftime('%Y-%m', "Order Date") AS Sales_Month,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM Orders
WHERE "Order Date" IS NOT NULL
GROUP BY strftime('%Y-%m', "Order Date")
ORDER BY Sales_Month;
