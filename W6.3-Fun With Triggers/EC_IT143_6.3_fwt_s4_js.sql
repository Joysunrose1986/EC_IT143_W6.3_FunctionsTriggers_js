CREATE TRIGGER trg_w3_customers_last_mod 
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS

/******************************************************************************************
NAME:        dbo.trg_w3_customers_last_mod
PURPOSE:     W3Schools Customers – Last Modified Date Trigger

MODIFICATION LOG:
Ver     Date        Author              Description
----    ----------  ------------------  ---------------------------------------------------
1.0     08/06/2025  Joysunrose Saplaco  1. Created trigger to track last modified date
                                        2. Based on EC IT143 Fun with Triggers assignment

RUNTIME:
1s

NOTES:
Updates the last_modified_date column whenever a record is updated.
This helps track when customer data was last changed.

******************************************************************************************/

UPDATE dbo.t_w3_schools_customers
SET last_modified_date = GETDATE()
WHERE CustomerID IN (
    SELECT DISTINCT CustomerID
    FROM inserted
);

