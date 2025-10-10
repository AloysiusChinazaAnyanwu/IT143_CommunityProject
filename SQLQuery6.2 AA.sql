USE EC_IT143_DA;
GO

SELECT ContactName, 
       dbo.fn_GetFirstName(ContactName) AS FirstName
FROM dbo.t_w3_schools_customers;

SELECT TABLE_SCHEMA, TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;

SELECT *
INTO dbo.t_w3_schools_customers
FROM dbo.v_w3_schools_customers;

SELECT TOP 10 * FROM dbo.t_w3_schools_customers;

-- =============================================
-- Author: Your Name
-- Function: Get First Name from ContactName
-- =============================================
CREATE OR ALTER FUNCTION dbo.fn_GetFirstName(@FullName NVARCHAR(100))
RETURNS NVARCHAR(50)
AS
BEGIN
    DECLARE @FirstName NVARCHAR(50);
    SET @FirstName = LEFT(@FullName, CHARINDEX(' ', @FullName + ' ') - 1);
    RETURN @FirstName;
END;
GO

SELECT ContactName, 
       dbo.fn_GetFirstName(ContactName) AS FirstName
FROM dbo.t_w3_schools_customers;

;WITH CTE AS (
    SELECT ContactName, dbo.fn_GetFirstName(ContactName) AS FirstName
    FROM dbo.t_w3_schools_customers
)
SELECT * 
FROM CTE
WHERE LEN(FirstName) = 0; -- should return 0 rows

CREATE OR ALTER FUNCTION dbo.fn_GetLastName(@FullName NVARCHAR(100))
RETURNS NVARCHAR(50)
AS
BEGIN
    DECLARE @LastName NVARCHAR(50);
    SET @LastName = LTRIM(RIGHT(@FullName, LEN(@FullName) - CHARINDEX(' ', @FullName)));
    RETURN @LastName;
END;
GO

ADD LastModifiedBy NVARCHAR(50),
    LastModifiedDate DATETIME;

    UPDATE dbo.t_w3_schools_customers
SET City = 'London',
    LastModifiedBy = 'AdminUser',
    LastModifiedDate = GETDATE()
WHERE CustomerID = 1;

SELECT CustomerID, City, LastModifiedBy, LastModifiedDate
FROM dbo.t_w3_schools_customers
WHERE CustomerID = 1;

USE EC_IT143_DA;
GO

-- =============================================
-- Author: Aloysisu
-- Trigger: Update Modified Info
-- =============================================
CREATE OR ALTER TRIGGER trg_UpdateModifiedInfo
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE c
    SET 
        c.LastModifiedDate = GETDATE(),
        c.LastModifiedBy = SUSER_NAME()
    FROM dbo.t_w3_schools_customers c
    INNER JOIN inserted i ON c.CustomerID = i.CustomerID;
END;
GO

UPDATE dbo.t_w3_schools_customers
SET City = 'London'
WHERE CustomerID = 1;

SELECT CustomerID, City, LastModifiedBy, LastModifiedDate
FROM dbo.t_w3_schools_customers
WHERE CustomerID = 1;