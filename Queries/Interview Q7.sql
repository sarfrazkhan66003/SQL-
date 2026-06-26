--- Q7 : Derive the output --- 
create database sales;
use sales;

drop table sales_data;
CREATE TABLE sales_data
(
    sales_date  DATE,
    customer_id VARCHAR(30),
    amount      DECIMAL(10,2) -- Storing as decimal instead of varchar
);

-- Insert data with correct date format and numeric amount
INSERT INTO sales_data VALUES ('2021-01-01', 'Cust-1', 50);
INSERT INTO sales_data VALUES ('2021-01-02', 'Cust-1', 50);
INSERT INTO sales_data VALUES ('2021-01-03', 'Cust-1', 50);
INSERT INTO sales_data VALUES ('2021-01-01', 'Cust-2', 100);
INSERT INTO sales_data VALUES ('2021-01-02', 'Cust-2', 100);
INSERT INTO sales_data VALUES ('2021-01-03', 'Cust-2', 100);
INSERT INTO sales_data VALUES ('2021-02-01', 'Cust-2', -100);
INSERT INTO sales_data VALUES ('2021-02-02', 'Cust-2', -100);
INSERT INTO sales_data VALUES ('2021-02-03', 'Cust-2', -100);
INSERT INTO sales_data VALUES ('2021-03-01', 'Cust-3', 1);
INSERT INTO sales_data VALUES ('2021-04-01', 'Cust-3', 1);
INSERT INTO sales_data VALUES ('2021-05-01', 'Cust-3', 1);
INSERT INTO sales_data VALUES ('2021-06-01', 'Cust-3', 1);
INSERT INTO sales_data VALUES ('2021-07-01', 'Cust-3', -1);
INSERT INTO sales_data VALUES ('2021-08-01', 'Cust-3', -1);
INSERT INTO sales_data VALUES ('2021-09-01', 'Cust-3', -1);
INSERT INTO sales_data VALUES ('2021-10-01', 'Cust-3', -1);
INSERT INTO sales_data VALUES ('2021-11-01', 'Cust-3', -1);
INSERT INTO sales_data VALUES ('2021-12-01', 'Cust-3', -1);

SELECT * FROM sales_data;

-- Solution in MSSQL using Pivot

SELECT 
    customer_id,
    CONCAT(IF(Jan_21 < 0, CONCAT('(', -Jan_21, ')$'), CONCAT(Jan_21, '$'))) AS Jan_21,
    CONCAT(IF(Feb_21 < 0, CONCAT('(', -Feb_21, ')$'), CONCAT(Feb_21, '$'))) AS Feb_21,
    CONCAT(IF(Mar_21 < 0, CONCAT('(', -Mar_21, ')$'), CONCAT(Mar_21, '$'))) AS Mar_21,
    CONCAT(IF(Apr_21 < 0, CONCAT('(', -Apr_21, ')$'), CONCAT(Apr_21, '$'))) AS Apr_21,
    CONCAT(IF(May_21 < 0, CONCAT('(', -May_21, ')$'), CONCAT(May_21, '$'))) AS May_21,
    CONCAT(IF(Jun_21 < 0, CONCAT('(', -Jun_21, ')$'), CONCAT(Jun_21, '$'))) AS Jun_21,
    CONCAT(IF(Jul_21 < 0, CONCAT('(', -Jul_21, ')$'), CONCAT(Jul_21, '$'))) AS Jul_21,
    CONCAT(IF(Aug_21 < 0, CONCAT('(', -Aug_21, ')$'), CONCAT(Aug_21, '$'))) AS Aug_21,
    CONCAT(IF(Sep_21 < 0, CONCAT('(', -Sep_21, ')$'), CONCAT(Sep_21, '$'))) AS Sep_21,
    CONCAT(IF(Oct_21 < 0, CONCAT('(', -Oct_21, ')$'), CONCAT(Oct_21, '$'))) AS Oct_21,
    CONCAT(IF(Nov_21 < 0, CONCAT('(', -Nov_21, ')$'), CONCAT(Nov_21, '$'))) AS Nov_21,
    CONCAT(IF(Dec_21 < 0, CONCAT('(', -Dec_21, ')$'), CONCAT(Dec_21, '$'))) AS Dec_21,
    IF(customer_id = 'Total', NULL, CONCAT(IF(total < 0, CONCAT('(', -total, ')$'), CONCAT(total, '$')))) AS total
FROM (
    SELECT 
        customer_id,
        SUM(CASE WHEN DATE_FORMAT(sales_date, '%b-%y') = 'Jan-21' THEN amount ELSE 0 END) AS Jan_21,
        SUM(CASE WHEN DATE_FORMAT(sales_date, '%b-%y') = 'Feb-21' THEN amount ELSE 0 END) AS Feb_21,
        SUM(CASE WHEN DATE_FORMAT(sales_date, '%b-%y') = 'Mar-21' THEN amount ELSE 0 END) AS Mar_21,
        SUM(CASE WHEN DATE_FORMAT(sales_date, '%b-%y') = 'Apr-21' THEN amount ELSE 0 END) AS Apr_21,
        SUM(CASE WHEN DATE_FORMAT(sales_date, '%b-%y') = 'May-21' THEN amount ELSE 0 END) AS May_21,
        SUM(CASE WHEN DATE_FORMAT(sales_date, '%b-%y') = 'Jun-21' THEN amount ELSE 0 END) AS Jun_21,
        SUM(CASE WHEN DATE_FORMAT(sales_date, '%b-%y') = 'Jul-21' THEN amount ELSE 0 END) AS Jul_21,
        SUM(CASE WHEN DATE_FORMAT(sales_date, '%b-%y') = 'Aug-21' THEN amount ELSE 0 END) AS Aug_21,
        SUM(CASE WHEN DATE_FORMAT(sales_date, '%b-%y') = 'Sep-21' THEN amount ELSE 0 END) AS Sep_21,
        SUM(CASE WHEN DATE_FORMAT(sales_date, '%b-%y') = 'Oct-21' THEN amount ELSE 0 END) AS Oct_21,
        SUM(CASE WHEN DATE_FORMAT(sales_date, '%b-%y') = 'Nov-21' THEN amount ELSE 0 END) AS Nov_21,
        SUM(CASE WHEN DATE_FORMAT(sales_date, '%b-%y') = 'Dec-21' THEN amount ELSE 0 END) AS Dec_21,
        SUM(amount) AS total
    FROM sales_data
    GROUP BY customer_id
    
    UNION
    
    SELECT 
        'Total' AS customer_id,
        SUM(CASE WHEN DATE_FORMAT(sales_date, '%b-%y') = 'Jan-21' THEN amount ELSE 0 END),
        SUM(CASE WHEN DATE_FORMAT(sales_date, '%b-%y') = 'Feb-21' THEN amount ELSE 0 END),
        SUM(CASE WHEN DATE_FORMAT(sales_date, '%b-%y') = 'Mar-21' THEN amount ELSE 0 END),
        SUM(CASE WHEN DATE_FORMAT(sales_date, '%b-%y') = 'Apr-21' THEN amount ELSE 0 END),
        SUM(CASE WHEN DATE_FORMAT(sales_date, '%b-%y') = 'May-21' THEN amount ELSE 0 END),
        SUM(CASE WHEN DATE_FORMAT(sales_date, '%b-%y') = 'Jun-21' THEN amount ELSE 0 END),
        SUM(CASE WHEN DATE_FORMAT(sales_date, '%b-%y') = 'Jul-21' THEN amount ELSE 0 END),
        SUM(CASE WHEN DATE_FORMAT(sales_date, '%b-%y') = 'Aug-21' THEN amount ELSE 0 END),
        SUM(CASE WHEN DATE_FORMAT(sales_date, '%b-%y') = 'Sep-21' THEN amount ELSE 0 END),
        SUM(CASE WHEN DATE_FORMAT(sales_date, '%b-%y') = 'Oct-21' THEN amount ELSE 0 END),
        SUM(CASE WHEN DATE_FORMAT(sales_date, '%b-%y') = 'Nov-21' THEN amount ELSE 0 END),
        SUM(CASE WHEN DATE_FORMAT(sales_date, '%b-%y') = 'Dec-21' THEN amount ELSE 0 END),
        NULL AS total
    FROM sales_data
) AS z;

