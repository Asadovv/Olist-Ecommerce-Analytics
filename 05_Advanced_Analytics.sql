USE OLIST_ECOMMERCE;
GO

-- 1. Monthly Revenue Analysis
SELECT
    YEAR(O.Purchase_Timestamp) AS Sales_Year,
    MONTH(O.Purchase_Timestamp) AS Sales_Month,
    COUNT(DISTINCT F.Order_ID) AS Total_Orders,
    SUM(F.Price) AS Total_Revenue
FROM DW.FACT_ORDER_ITEMS F
INNER JOIN DW.DIM_ORDERS O
    ON F.Order_ID = O.Order_ID
GROUP BY
    YEAR(O.Purchase_Timestamp),
    MONTH(O.Purchase_Timestamp)
ORDER BY
    Sales_Year,
    Sales_Month;
GO

-- 2. Top 10 Product Categories
SELECT TOP 10
    P.Category_Name,
    COUNT(*) AS Total_Items,
    SUM(F.Price) AS Total_Revenue
FROM DW.FACT_ORDER_ITEMS F
INNER JOIN DW.DIM_PRODUCTS P
    ON F.Product_Key = P.Product_Key
GROUP BY P.Category_Name
ORDER BY Total_Revenue DESC;
GO

-- 3. Top 10 Sellers
SELECT TOP 10
    S.Seller_ID,
    S.City,
    S.State,
    COUNT(*) AS Total_Items,
    COUNT(DISTINCT F.Order_ID) AS Total_Orders,
    SUM(F.Price) AS Total_Revenue
FROM DW.FACT_ORDER_ITEMS F
INNER JOIN DW.DIM_SELLERS S
    ON F.Seller_Key = S.Seller_Key
GROUP BY
    S.Seller_ID,
    S.City,
    S.State
ORDER BY Total_Revenue DESC;
GO

-- 4. State Revenue Analysis
SELECT
    C.State,
    COUNT(DISTINCT F.Order_ID) AS Total_Orders,
    COUNT(*) AS Total_Items,
    COUNT(DISTINCT C.Customer_ID) AS Unique_Customers,
    SUM(F.Price) AS Total_Revenue,
    AVG(F.Price) AS Average_Item_Price
FROM DW.FACT_ORDER_ITEMS F
INNER JOIN DW.DIM_CUSTOMERS C
    ON F.Customer_Key = C.Customer_Key
GROUP BY C.State
ORDER BY Total_Revenue DESC;
GO