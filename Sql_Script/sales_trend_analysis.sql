/* =========================================
   TASK 6 - Sales Trend Analysis
   ========================================= */


-- Monthly Revenue Analysis

SELECT
    YEAR([Date]) AS Sales_Year,
    MONTH([Date]) AS Sales_Month,
    SUM(Total_Revenue) AS Monthly_Revenue
FROM [Online Sales Data]
GROUP BY
    YEAR([Date]),
    MONTH([Date])
ORDER BY
    Sales_Year,
    Sales_Month;


-- Monthly Order Volume

SELECT
    YEAR([Date]) AS Sales_Year,
    MONTH([Date]) AS Sales_Month,
    COUNT(*) AS Order_Volume
FROM [Online Sales Data]
GROUP BY
    YEAR([Date]),
    MONTH([Date])
ORDER BY
    Sales_Year,
    Sales_Month;


-- Monthly Revenue + Order Volume

SELECT
    YEAR([Date]) AS Sales_Year,
    MONTH([Date]) AS Sales_Month,
    SUM(Total_Revenue) AS Monthly_Revenue,
    COUNT(*) AS Order_Volume
FROM [Online Sales Data]
GROUP BY
    YEAR([Date]),
    MONTH([Date])
ORDER BY
    Sales_Year,
    Sales_Month;


-- Top 3 Months by Sales

SELECT TOP 3
    YEAR([Date]) AS Sales_Year,
    MONTH([Date]) AS Sales_Month,
    SUM(Total_Revenue) AS Monthly_Revenue
FROM [Online Sales Data]
GROUP BY
    YEAR([Date]),
    MONTH([Date])
ORDER BY
    Monthly_Revenue DESC;


-- Revenue by Product Category

SELECT
    Product_Category,
    SUM(Total_Revenue) AS Total_Revenue
FROM [Online Sales Data]
GROUP BY Product_Category
ORDER BY Total_Revenue DESC;


-- Revenue by Region

SELECT
    Region,
    SUM(Total_Revenue) AS Total_Revenue
FROM [Online Sales Data]
GROUP BY Region
ORDER BY Total_Revenue DESC;