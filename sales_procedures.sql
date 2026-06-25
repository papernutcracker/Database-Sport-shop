USE sports_shop;
GO

DROP PROCEDURE IF EXISTS get_most_successful_seller;
GO
CREATE PROCEDURE get_most_successful_seller
AS
BEGIN
    SELECT TOP 1 s.seller_id, s.first_name, s.last_name, SUM(sa.total_amount) AS total_sales_amount
    FROM sellers s
    JOIN sales sa ON s.seller_id = sa.seller_id
    GROUP BY s.seller_id, s.first_name, s.last_name
    ORDER BY total_sales_amount DESC;
END;
GO