--Query 1--
--This query is intended to find the profits of the ski company, year by year--
WITH weekly_revenue AS (
	SELECT 
		c.year, 
		c.week_of_year, 
		SUM(ws.net_sales) AS revenue 
	FROM weekly_sales ws 
	JOIN calendar c ON ws.week_start_date = c.week_start_date 
	GROUP BY c.year, c.week_of_year 
)
SELECT 
	year, 
	week_of_year, 
	ROUND(revenue, 2) AS weekly_revenue, 
	ROUND(SUM(revenue) OVER(PARTITION BY year ORDER BY week_of_year), 2) AS cumulative__yearly_revenue
FROM weekly_revenue 
ORDER BY year, week_of_year;


--Query 2--
--This query is intended to rank the top 10 products by profit--
WITH product_profits AS (
	SELECT
		p.product_name,
		ROUND(SUM(ws.gross_profit - ws.cogs), 2) AS total_profit,
		SUM(ws.units_sold) AS total_units_sold
	FROM weekly_sales ws
	INNER JOIN products p ON ws.sku_id = p.sku_id 
	GROUP BY p.product_name
)
SELECT
	RANK() OVER (ORDER BY total_profit DESC) AS profit_rank,
	product_name,
	total_profit,
	total_units_sold
FROM product_profits
ORDER BY profit_rank
LIMIT 10;

--Query 3--
--This query is intended to find the monthly profits and compare them to determine whether the company is making a profit--
WITH monthly_profits AS (
	SELECT
		c.year,
		c.month,
		c.week_start_date,
		ROUND(SUM(ws.gross_profit), 2) AS monthly_profit
	FROM weekly_sales ws
	JOIN calendar c ON ws.week_start_date = c.week_start_date
	GROUP BY c.year, c.month	
),
previous_monthly_profits AS (
	SELECT 
		year,
		month,
		week_start_date,
		monthly_profit,
		LAG(monthly_profit) OVER (ORDER BY year, month) AS previous_monthly_profit
	FROM monthly_profits
)
SELECT
	week_start_date,
	monthly_profit,
	previous_monthly_profit,
	ROUND(monthly_profit - previous_monthly_profit, 2) AS profit_change
FROM previous_monthly_profits
ORDER BY year, month;

--Query 4--
--This query is intended to compare the stores in the different regions to determine which store is doing the best--
SELECT
	s.region,
	s.store_name,
	s.channel,
	SUM(ws.units_sold) AS units_sold,
	ROUND(SUM(ws.net_sales), 2) AS revenue,
	ROUND(SUM(ws.gross_profit), 2) AS profit
FROM weekly_sales ws
JOIN stores s ON ws.store_id = s.store_id
GROUP BY s.region, s.store_name
ORDER BY profit DESC;

--Query 5--
--This query is intended to check the inventory for each product to determine whether or not it needs to be restocked--
WITH current_inventory AS (
	SELECT
		ws.store_id,
		ws.sku_id,
		ws.week_start_date,
		ws.inventory_on_hand,
		ROW_NUMBER() OVER (
			PARTITION BY ws.store_id, ws.sku_id
			ORDER BY ws.week_start_date DESC
		) AS row_number
	FROM weekly_sales ws
)
SELECT
	s.store_name,
	p.product_name,
	p.category,
	ci.inventory_on_hand,
	CASE
		WHEN ci.inventory_on_hand <= 5 THEN 'Needs a restock'
		WHEN ci.inventory_on_hand <= 15 THEN 'Will need a restock soon'
		ELSE 'Doesnt need a restock'
	END
FROM current_inventory ci
JOIN products p ON ci.sku_id = p.sku_id
JOIN stores s ON ci.store_id = s.store_id
WHERE ci.row_number = 1
ORDER BY ci.inventory_on_hand ASC;
	