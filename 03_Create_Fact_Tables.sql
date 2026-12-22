USE OLIST_ECOMMERCE;
GO

-- FACT_ORDER_ITEMS
CREATE TABLE DW.FACT_ORDER_ITEMS
(
    Order_Item_Key INT IDENTITY(1,1) PRIMARY KEY,
    Order_ID NVARCHAR(50),
    Product_Key INT,
    Customer_Key INT,
    Seller_Key INT,
    Order_Item_ID INT,
    Shipping_Limit_Date DATETIME2,
    Price DECIMAL(18,2),
    Freight_Value DECIMAL(18,2),
    Created_Date DATETIME2 DEFAULT GETDATE(),

    CONSTRAINT FK_FACT_PRODUCTS
        FOREIGN KEY (Product_Key)
        REFERENCES DW.DIM_PRODUCTS(Product_Key),

    CONSTRAINT FK_FACT_CUSTOMERS
        FOREIGN KEY (Customer_Key)
        REFERENCES DW.DIM_CUSTOMERS(Customer_Key),

    CONSTRAINT FK_FACT_SELLERS
        FOREIGN KEY (Seller_Key)
        REFERENCES DW.DIM_SELLERS(Seller_Key)
);
GO