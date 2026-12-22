USE OLIST_ECOMMERCE;
GO

-- 1. Load Customers
INSERT INTO DW.DIM_CUSTOMERS
(
    Customer_ID,
    Customer_Unique_ID,
    Zip_Code,
    City,
    State
)
SELECT
    C.customer_id,
    C.customer_unique_id,
    C.customer_zip_code_prefix,
    C.customer_city,
    C.customer_state
FROM STAGING.Customers C
WHERE NOT EXISTS
(
    SELECT 1
    FROM DW.DIM_CUSTOMERS D
    WHERE D.Customer_ID = C.customer_id
);
GO

-- 2. Load Sellers
INSERT INTO DW.DIM_SELLERS
(
    Seller_ID,
    Zip_Code,
    City,
    State
)
SELECT
    S.seller_id,
    S.seller_zip_code_prefix,
    S.seller_city,
    S.seller_state
FROM STAGING.Sellers S
WHERE NOT EXISTS
(
    SELECT 1
    FROM DW.DIM_SELLERS D
    WHERE D.Seller_ID = S.seller_id
);
GO

-- 3. Load Orders
INSERT INTO DW.DIM_ORDERS
(
    Order_ID,
    Order_Status,
    Purchase_Timestamp,
    Approved_At,
    Delivered_Carrier_Date,
    Delivered_Customer_Date,
    Estimated_Delivery_Date
)
SELECT
    O.order_id,
    O.order_status,
    TRY_CONVERT(DATETIME2, O.order_purchase_timestamp),
    TRY_CONVERT(DATETIME2, O.order_approved_at),
    TRY_CONVERT(DATETIME2, O.order_delivered_carrier_date),
    TRY_CONVERT(DATETIME2, O.order_delivered_customer_date),
    TRY_CONVERT(DATETIME2, O.order_estimated_delivery_date)
FROM STAGING.Orders O
WHERE NOT EXISTS
(
    SELECT 1
    FROM DW.DIM_ORDERS D
    WHERE D.Order_ID = O.order_id
);
GO