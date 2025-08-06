CREATE FUNCTION [dbo].[udf_parse_first_name]
(@v_combined_name AS VARCHAR(500)
)
RETURNS VARCHAR(100)

/*****************************************************************************************************************
NAME:    dbo.udf_parse_first_name
PURPOSE: Parse First Name from combined name

MODIFICATION LOG:
Ver      Date        Author              Description
-----   ----------   ------------------   -------------------------------------------------------------------------------
1.0     08/06/2025   Joysunrose Saplaco   1. Created base function for educational use in EC IT440 final project
                                          2. Adheres to naming and documentation standards for SQL/T-SQL submissions

RUNTIME: 
1s

NOTES: 
Adapted from the following...
https://stackoverflow.com/questions/5145791/extracting-first-name-and-last-name
******************************************************************************************************************/


BEGIN
    DECLARE @v_first_name AS VARCHAR(100);

    SET @v_first_name = LEFT(@v_combined_name, CHARINDEX(' ', @v_combined_name + ' ') - 1);

    RETURN @v_first_name;
END;
GO

