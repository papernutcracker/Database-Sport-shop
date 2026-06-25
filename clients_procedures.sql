USE sports_shop;
GO

DROP PROCEDURE IF EXISTS get_top_3_oldest_clients;
GO
CREATE PROCEDURE get_top_3_oldest_clients
AS
BEGIN
    SELECT TOP 3 * FROM clients
    ORDER BY registration_date ASC;
END;
GO

DROP PROCEDURE IF EXISTS delete_clients_after_date;
GO
CREATE PROCEDURE delete_clients_after_date
    @p_target_date DATE,
    @p_deleted_count INT OUTPUT
AS
BEGIN
    DELETE FROM clients 
    WHERE registration_date > @p_target_date;
    
    SET @p_deleted_count = @@ROWCOUNT;
END;
GO