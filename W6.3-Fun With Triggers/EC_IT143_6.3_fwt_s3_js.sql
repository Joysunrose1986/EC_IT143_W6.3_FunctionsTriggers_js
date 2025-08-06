-- Q1: How to keep track of when a record was last modified?
-- A1: Add a column to store the last modified date

ALTER TABLE dbo.t_w3_schools_customers
ADD last_modified_date DATETIME DEFAULT GETDATE();

-- Q2: How to keep track of who last modified a record?
-- A2: Add a column to store the modifying user
-- https://stackoverflow.com/questions/9522982/t-sql-trigger-update
-- https://stackoverflow.com/questions/4574010/how-to-create-trigger-to-keep-track-of-last-changed-data


