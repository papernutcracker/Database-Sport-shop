USE sports_shop;
GO

DROP PROCEDURE IF EXISTS get_all_products;
GO
CREATE PROCEDURE get_all_products
AS
BEGIN
    SELECT * FROM products;
END;
GO

DROP PROCEDURE IF EXISTS get_products_by_category;
GO
CREATE PROCEDURE get_products_by_category
    @p_category_name NVARCHAR(100)
AS
BEGIN
    SELECT * FROM products 
    WHERE category = @p_category_name;
END;
GO

DROP PROCEDURE IF EXISTS check_manufacturer_in_stock;
GO
CREATE PROCEDURE check_manufacturer_in_stock
    @p_manufacturer_name NVARCHAR(100),
    @p_is_available VARCHAR(3) OUTPUT
AS
BEGIN
    DECLARE @v_product_count INT;
    
    SELECT @v_product_count = COUNT(*) 
    FROM products
    WHERE manufacturer = @p_manufacturer_name AND stock_quantity > 0;
    
    IF @v_product_count > 0
        SET @p_is_available = 'yes';
    ELSE
        SET @p_is_available = 'no';
END;
GO

DROP PROCEDURE IF EXISTS get_most_popular_manufacturer;
GO
CREATE PROCEDURE get_most_popular_manufacturer
AS
BEGIN
    SELECT TOP 1 p.manufacturer, SUM(si.quantity * si.price) AS total_sales_amount
    FROM products p
    JOIN sale_items si ON p.product_id = si.product_id
    GROUP BY p.manufacturer
    ORDER BY total_sales_amount DESC;
END;
GO