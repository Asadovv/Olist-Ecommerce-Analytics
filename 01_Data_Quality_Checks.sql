USE OLIST_ECOMMERCE;
GO

-- 1. Orders Data Quality
SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT order_id) AS Unique_Orders,
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS Null_Order_ID,
    SUM(CASE WHEN order_status IS NULL THEN 1 ELSE 0 END) AS Null_Order_Status
FROM STAGING.Orders;
GO

-- 2. Customers Data Quality
SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT customer_id) AS Unique_Customers,
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS Null_Customer_ID
FROM STAGING.Customers;
GO

-- 3. Products Data Quality
SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT product_id) AS Unique_Products,
    SUM(CASE WHEN product_category_name IS NULL THEN 1 ELSE 0 END) AS Null_Category
FROM STAGING.Olist_Products_Dataset;
GO

-- 4. Order Items Data Quality
SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS Null_Order_ID,
    SUM(CASE WHEN product_id IS NULL THEN 1 ELSE 0 END) AS Null_Product_ID,
    SUM(CASE WHEN seller_id IS NULL THEN 1 ELSE 0 END) AS Null_Seller_ID
FROM STAGING.Order_Items;
GO