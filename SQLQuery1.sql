SELECT * FROM Blinkit_data

UPDATE Blinkit_data
SET Item_Fat_Content = 
CASE
WHEN Item_Fat_Content IN ('LF' , 'low fat') THEN 'Low Fat'
WHEN Item_Fat_Content = 'reg' THEN 'Regular'
ELSE Item_Fat_Content
END

SELECT CAST(SUM(Sales)/1000000 AS DECIMAL(10,2)) AS Total_sales_millions
FROM Blinkit_data
WHERE Outlet_Establishment_Year = 2022

SELECT COUNT(*) AS No_Of_Items FROM Blinkit_data
WHERE Outlet_Establishment_Year = 2022

SELECT CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating FROM Blinkit_data

SELECT  Item_Fat_Content,
         CAST(SUM(Sales)/1000 AS Decimal(10,2)) AS Total_Sales_Thousands,
         CAST(AVG(Sales) AS DECIMAL(10,1)) AS Avg_Sales,
         COUNT(*) AS No_Of_Items,
         CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating
FROM Blinkit_data
GROUP BY Item_Fat_Content
ORDER BY Total_Sales_Thousands DESC

SELECT TOP 5 Item_Type,
         CAST(SUM(Sales) AS Decimal(10,2)) AS Total_Sales,
         CAST(AVG(Sales) AS DECIMAL(10,1)) AS Avg_Sales,
         COUNT(*) AS No_Of_Items,
         CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating
FROM Blinkit_data
GROUP BY Item_Type
ORDER BY Total_Sales ASC

SELECT Outlet_Location_Type, Item_Fat_Content,
         CAST(SUM(Sales) AS Decimal(10,2)) AS Total_Sales
FROM Blinkit_data
GROUP BY Outlet_Location_Type, Item_Fat_Content
ORDER BY Total_Sales ASC

SELECT Outlet_Location_Type,
       ISNULL([Low Fat],0) AS Low_Fat,
       ISNULL([Regular],0) AS Regular
FROM
(
    SELECT Outlet_Location_Type, Item_Fat_Content,
    CAST(SUM(Sales) AS Decimal(10,2)) AS Total_Sales
    FROM Blinkit_data
    GROUP BY Outlet_Location_Type, Item_Fat_Content
) AS SourceTable
PIVOT
(
    SUM(Total_Sales)
    for Item_Fat_Content in ([Low Fat], [Regular])
) AS PivotTable
ORDER BY Outlet_Location_Type;

SELECT Outlet_Establishment_Year,
         CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales,
         CAST(AVG(Sales) AS DECIMAL(10,1)) AS Avg_Sales,
         COUNT(*) AS No_Of_Items,
         CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating
FROM Blinkit_data
GROUP BY Outlet_Establishment_Year
ORDER BY Outlet_Establishment_Year ASC

SELECT
    Outlet_Size,
    CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales,
    CAST(
         SUM(Sales)*100.0/SUM(SUM(Sales)) OVER()
         AS DECIMAL(10,2)) AS Sales_Percentage
FROM Blinkit_data
GROUP BY Outlet_Size
ORDER BY Total_Sales DESC;

SELECT Outlet_Location_Type,
         CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales,
         CAST(SUM(Sales)*100.0/SUM(SUM(Sales)) OVER() AS DECIMAL(10,2)) AS Sales_Percentage,
         CAST(AVG(Sales) AS DECIMAL(10,1)) AS Avg_Sales,
         COUNT(*) AS No_Of_Items,
         CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating
FROM Blinkit_data
GROUP BY Outlet_Location_Type
ORDER BY Total_Sales DESC 

SELECT Outlet_Type,
         CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales,
         CAST(SUM(Sales)*100.0/SUM(SUM(Sales)) OVER() AS DECIMAL(10,2)) AS Sales_Percentage,
         CAST(AVG(Sales) AS DECIMAL(10,1)) AS Avg_Sales,
         COUNT(*) AS No_Of_Items,
         CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating
FROM Blinkit_data
GROUP BY Outlet_Type
ORDER BY Total_Sales DESC