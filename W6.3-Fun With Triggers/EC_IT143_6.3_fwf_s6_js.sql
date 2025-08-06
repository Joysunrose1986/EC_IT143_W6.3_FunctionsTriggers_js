-- Step 1: Clean up test data
DELETE FROM dbo.t_w3_schools_customers
WHERE CustomerName IN ('Test Customer A', 'Test Customer B', 'Test Customer C');

-- Step 2: Insert test rows
INSERT INTO dbo.t_w3_schools_customers (CustomerName)
VALUES ('Test Customer A'), ('Test Customer B');

-- Step 3: View inserted rows
SELECT *
FROM dbo.t_w3_schools_customers AS t;

-- Step 4: Update one row to trigger the audit
UPDATE dbo.t_w3_schools_customers
SET CustomerName = 'Test Customer C'
WHERE CustomerName = 'Test Customer B';

-- Step 5: View updated rows to confirm audit fields
SELECT *
FROM dbo.t_w3_schools_customers AS t;

-- Q4: How to keep track of who last modified a record?
-- A4: This work for servers and initial insert

-- Step 6: Add audit columns to track changes
ALTER TABLE dbo.t_w3_schools_customers
ADD 
    last_modified_by VARCHAR(50) DEFAULT SUSER_NAME(),
    last_modified_date DATETIME DEFAULT GETDATE();

