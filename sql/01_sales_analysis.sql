-- ==========================================
-- Online Retail Sales Analysis
-- 电商零售销售数据分析项目
-- Database: SQLite
-- ==========================================

-- 1. 总销售额分析
-- 计算整个数据集的总销售额

SELECT
    SUM(Sales) AS TotalSales
FROM sales;

-- ==========================================
-- 2. 月度销售额分析
-- 查看每个月的销售额变化
-- ==========================================

SELECT
    Month,
    SUM(Sales) AS MonthlySales
FROM sales
GROUP BY Month
ORDER BY Month;

-- ==========================================
-- 3. 商品销售额 TOP 10
-- 统计销售额最高的10种商品
-- ==========================================

SELECT
    Description,
    SUM(Sales) AS TotalSales
FROM sales
GROUP BY Description
ORDER BY TotalSales DESC
LIMIT 10;

-- ==========================================
-- 4. 普通商品销售额 TOP 10
-- 排除邮费、网站邮寄、手动调整和折扣项目
-- ==========================================

SELECT
    Description,
    SUM(Sales) AS TotalSales
FROM sales
WHERE UPPER(Description) NOT LIKE '%POSTAGE%'
  AND UPPER(Description) NOT LIKE '%DOTCOM%'
  AND UPPER(Description) NOT LIKE '%MANUAL%'
  AND UPPER(Description) NOT LIKE '%DISCOUNT%'
GROUP BY Description
ORDER BY TotalSales DESC
LIMIT 10;

-- ==========================================
-- 5. 客户消费 TOP 10
-- 统计客户总消费额、订单数和平均订单金额
-- ==========================================

SELECT
    CustomerID,
    SUM(Sales) AS TotalSales,
    COUNT(DISTINCT InvoiceNo) AS OrderCount,
    ROUND(
        SUM(Sales) / COUNT(DISTINCT InvoiceNo),
        2
    ) AS AverageOrderValue
FROM sales
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID
ORDER BY TotalSales DESC
LIMIT 10;

-- ==========================================
-- 6. 国家销售额 TOP 10
-- 分析不同国家的销售额贡献
-- ==========================================

SELECT
    Country,
    SUM(Sales) AS TotalSales
FROM sales
GROUP BY Country
ORDER BY TotalSales DESC
LIMIT 10;