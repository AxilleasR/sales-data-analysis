-- Superstore Sales Analysis
-- SQL analysis of sales, profit, discounts and returns
USE superstore_analysis;
-- Overall sales and profit
select round(sum(Sales),2)as `TOTAL SALES`, 
	   round(sum(Profit),2)as `TOTAL PROFIT`,
       concat(round(sum(profit)/sum(sales)*100,2),"%") as `PROFIT MARGIN`
from orders_final;
-- Sales and profit by category
SELECT
    Category,
    ROUND(SUM(Sales), 2) AS `TOTAL SALES`,
    ROUND(SUM(Profit), 2) AS `TOTAL PROFIT`,
    ROUND(SUM(Profit) / SUM(Sales) * 100, 2) AS `PROFIT MARGIN`
FROM orders_final
GROUP BY Category
ORDER BY 2 DESC;
--  Top 5 most profitable sub-categories
select `Sub-Category`,
        round(sum(profit),2) as `Total Profit`
from orders_final
group by `Sub-Category`
order by 2 desc
limit 5;
--  Sub-categories with negative profit
select `Sub-Category`,
		round(sum(sales),2) as `Total Sales`,
        round(sum(profit),2) as `Total Profit`,
        round(sum(profit)/sum(sales)*100,2) as `Profit Margin`
from orders_final
group by `Sub-Category`
having `Total Profit`<0
order by 3;
	-- Discounts and profitability in Tables
select discount,
	round(sum(sales),2) as `Total Sales`,
    round(sum(profit),2) as `Total Profit`,
    round(sum(Profit) / sum(Sales) * 100, 2) AS `Profit Margin`,
    count(*) as "Total Records"
from orders_final
where `sub-category`="Tables"
group by discount
order by 1;
-- Yearly sales and profit
select year(order_date_clean) as Year,
		round(sum(sales),2) as "Total Sales",
        round(sum(profit),2) as "Total Profit",
        round(sum(profit)/sum(sales)*100,2) as "Profit Margin"
from orders_final
group by 1
order by 1;

-- Year-over-year sales and profit growth
with yearly_sales as (
	select year(order_date_clean) as Year,
		   sum(sales) as `Total Sales`,
           sum(profit) as "Total Profit"
	from orders_final
    group by Year
),
sales_with_lag as ( 
	select Year,
    `Total Sales`,
    lag(`Total Sales`) over (order by Year) as "Previous Year Sales",
    `Total Profit`,
    lag(`Total Profit`) over (order by Year) as "Previous Year Profit"
    from yearly_sales
)
Select Year,
	   round(`Total sales`,2) as "Total Sales",
       round(`Previous Year Sales`,2) as "Previous Year Sales",
       round((`Total sales`-`Previous Year Sales`)/nullif(`Previous Year Sales`,0)*100,2) as Sales_YoY_growth,
       round(`Total Profit`,2) as "Total Profit",
       round(`Previous Year Profit`,2) as "Previous Year Profit",
       round((`Total Profit`-`Previous Year Profit`)/nullif(`Previous Year Profit`,0)*100,2) as Profit_YoY_growth
       from sales_with_lag
       order by 1;
-- Monthly sales and profit
Select year(order_date_clean)as Year,
	   month(order_date_clean)as Month,
	   round(sum(sales),2) as Total_Sales,
       round(sum(Profit),2) as Total_Profit
from orders_final
group by Year,month
order by 1 ,2;
 -- month over month sales growth
with montly_sales as(
	select year(order_date_clean)as Year,
	       month(order_date_clean)as Month,
	       sum(sales) as Total_Sales
	from orders_final
group by Year,month
order by 1 ,2),
sales_with_lag as ( 
	select Year,Month,
    Total_Sales,
    lag(Total_Sales) over (order by Year,Month) as "Previous Month Sales"
    from montly_sales
)
       Select Year,Month,
	   round(Total_Sales,2) as "Total Sales",
       round(`Previous Month Sales`,2) as "Previous Month Sales",
       round((Total_Sales-`Previous Month Sales`)/nullif(`Previous Month Sales`,0)*100,2) as Sales_MoM_growth
       from sales_with_lag
       order by 1,2;

select o.`Order ID`,
		Category,
        `sub-category`,
        sales,
        profit
from orders_final o join returns r 
	on o.`Order ID`=r.`Order ID` ;

select o.`Order ID`,
		o.Sales,
        r.Returned
from returns r  left join orders_final o
on r.`order id`=o.`order id`;

select o.`ORder ID`,
	   o.sales,
       o.profit,
       r.Returned
from orders_final o left join returns r
on o.`Order ID`=r.`order id` 
where r.returned is null;

select o.category As Category,
count(*) as Total_Lines,
count(r.returned) as Returned_Order_Lines,
round(COUNT(r.Returned) / COUNT(*)*100,2) as Return_rate
from orders_final o left join returns r
on o.`order id`=r.`order id`
group by category
order by 2 desc;
-- overall order return rate
select count(distinct o.`order id`) as Total_Orders,
	count(distinct r.`order id`) as Returned_Orders,
	round(count(distinct r.`order id`)/count(distinct o.`order id`)*100,2) as Return_Rate
from orders_final o left join returns r
on o.`order id`=r.`order id`;

--  Most profitable sub-category in each category
with ranked_profit as (
select category,
	   `sub-category`,
       round(sum(profit),2) as Total_Profit,
	   rank() over(partition by category order by sum(profit) desc) as Profit_Rank
from orders_final
group by category,`sub-category`
)
select category,
	   `sub-category`,
       Total_Profit,
       Profit_Rank
from ranked_profit
where Profit_Rank=1;

--  Profit contribution percentage by category
select category,
	   round(sum(profit),2) as Total_Profit,
       round(
			sum(profit)/sum(sum(profit)) over()*100,2
            ) as Profit_Percentage
from orders_final
group by category;

select o.category,
	   round(sum(sales),2) as Total_Sales,
       round(sum(case when r.returned="Yes" then o.sales else 0 end),2) as Returned_Order_Sales,
       round(sum(case when r.returned="Yes" then o.sales else 0 end)/sum(sales)*100,2) as Returned_Sales_Percentage
from orders_final o left join returns r 
on o.`order id`=r.`order id`
group by category
order by 3 desc;











       

    

		




