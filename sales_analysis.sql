-- 1) Preview the data
SELECT TOP 20 * FROM dbo.sales;
-- 2) Data size
SELECT COUNT(*) AS total_rows,
       COUNT(DISTINCT invoice_no)    AS invoices,
       COUNT(DISTINCT item_name)     AS items,
       COUNT(DISTINCT customer_name) AS customers
FROM dbo.sales;
-- 3) Null check
SELECT
    SUM(CASE WHEN customer_name  IS NULL THEN 1 ELSE 0 END) AS null_customer,
    SUM(CASE WHEN item_name      IS NULL THEN 1 ELSE 0 END) AS null_item,
    SUM(CASE WHEN unit_cost      IS NULL THEN 1 ELSE 0 END) AS null_cost,
    SUM(CASE WHEN sale_date      IS NULL THEN 1 ELSE 0 END) AS null_date
FROM dbo.sales;
-- 4) Payment methods
SELECT payment_method, COUNT(*) AS rows_count
FROM dbo.sales
GROUP BY payment_method;
-- 5) Overall totals
SELECT SUM(sales_value) AS total_sales,
       SUM(returns_value) AS total_returns,
       SUM(net_sales) AS net_sales
FROM dbo.sales;
-- 6) Date range and profit margin
SELECT MIN(sale_date) AS first_date, MAX(sale_date) AS last_date,
       SUM(net_sales) AS net_sales, SUM(profit) AS profit,
       ROUND(SUM(profit) * 100.0 / SUM(net_sales), 2) AS margin_pct
FROM dbo.vw_sales_clean;
-- 7) Monthly sales and profit
SELECT month_no, month_name, SUM(net_sales) AS net_sales, SUM(profit) AS profit
FROM dbo.vw_sales_clean
GROUP BY month_no, month_name
ORDER BY month_no;
-- 8) Top 10 items by net sales
SELECT TOP 10 item_name, SUM(qty_sold) AS qty, SUM(net_sales) AS net_sales, SUM(profit) AS profit
FROM dbo.vw_sales_clean
GROUP BY item_name
ORDER BY net_sales DESC;
-- 9) Top 10 customers
SELECT TOP 10 customer_name, SUM(net_sales) AS net_sales
FROM dbo.vw_sales_clean
GROUP BY customer_name
ORDER BY net_sales DESC;
-- 10) Payment mix
SELECT payment_method,
       SUM(net_sales) AS net_sales,
       ROUND(SUM(net_sales) * 100.0 / SUM(SUM(net_sales)) OVER (), 2) AS pct
FROM dbo.vw_sales_clean
GROUP BY payment_method;
-- 11) Most returned items
SELECT TOP 10 item_name, SUM(qty_returned) AS returned_qty, SUM(returns_value) AS returns_value
FROM dbo.vw_sales_clean
WHERE is_return = 1
GROUP BY item_name
ORDER BY returns_value DESC;
-- 12) Peak hours
SELECT sale_hour, SUM(net_sales) AS net_sales
FROM dbo.vw_sales_clean
GROUP BY sale_hour
ORDER BY sale_hour;
-- 13) Items that lose money
SELECT TOP 10 item_name, SUM(profit) AS profit
FROM dbo.vw_sales_clean
GROUP BY item_name
HAVING SUM(profit) < 0
ORDER BY profit;
-- 14) Final query: clean view used as the Power BI source
SELECT
    invoice_no,
    sale_datetime,
    sale_date,
    sale_year,
    month_no,
    month_name,
    sale_hour,
    customer_name,
    item_name,
    payment_method,
    qty_sold,
    qty_returned,
    net_qty,
    unit_price,
    unit_cost,
    sales_value,
    returns_value,
    net_sales,
    total_cost,
    profit,
    is_return
FROM dbo.vw_sales_clean;