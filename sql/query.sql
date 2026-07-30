describe list_of_orders;

alter table list_of_orders
modify Order_ID varchar(40);

alter table Order_details
modify `Order ID` varchar(40);

alter table list_of_orders
rename column `Order ID` to Order_ID;

alter table list_of_orders
rename column `Order Date` to Order_date;
use learn;
# (SELECT, WHERE, ORDER BY, LIMIT)



-- Display all records from the **List of Orders** table.

select * from list_of_orders;

-- Display only the **CustomerName**, **City**, and **State** columns.
select CustomerName, City, State
from 
list_of_orders;


-- Find all orders placed in a specific state (e.g., "California").

select * from list_of_orders
where state = "Gujarat";

-- Find all customers from a specific city.

select * from list_of_orders
where City = "Surat";

-- Display the first 10 orders.

select *from list_of_orders
limit 10;




-- Display all orders sorted by **Order Date** from newest to oldest.

select * from list_of_orders
order by Order_date desc;

-- Display all customers sorted alphabetically.

select * from list_of_orders
order by CustomerName asc;

# Filtering (WHERE, AND, OR, IN, BETWEEN, LIKE)

### 8.

-- Find all orders placed between two given dates.

select * from list_of_orders
where Order_date between "31-07-2018" and "31-12-2018";
-- Find customers whose names start with the letter **A**.

select CustomerName from list_of_orders
where CustomerName like "A%";

-- Find customers whose names contain **"son"**.

select CustomerName from list_of_orders
where CustomerName like "%son%";

-- Find orders from multiple states using the **IN** operator.

select * from list_of_orders
where State in ("West Bengal" , "Uttar Pradesh");

-- Find orders that are **not** from a specific state.

select * from list_of_orders
where State Not in ("West Bengal" , "Uttar Pradesh");

# Aggregation (COUNT, SUM, AVG, MIN, MAX)



-- Count the total number of orders.

select count(*) as total_orders 
from list_of_orders;


-- Calculate the total sales amount.

 select sum(Amount) as total_sales 
 from order_details;

-- Calculate the total profit.
select sum(profit) as `total profit` from order_details;


-- Find the average order amount.

select avg(amount) as average from order_details;

-- Find the highest sales amount.

select max(amount) as `max sales amount` from order_details;

-- Find the lowest sales amount.

select min(amount) as `lowest sales amount` from order_details;

# GROUP BY


-- Calculate the total sales amount for each category.

select category,sum(amount) as `toal sales amount` 
from order_details
group by category;

-- Calculate the total profit for each category.

select category,sum(profit) as `Total profit` 
from order_details
group by category;

-- Find the total quantity sold for each sub-category.

select `Sub-Category`,sum(quantity) as "total quantity"
from order_details
group by `Sub-Category`;

-- Count how many orders belong to each category.

select category,count(`Order ID`) as `order count`
from order_details
group by category;

-- Find the average profit for each category.
select category,avg(profit) as `Average profit` 
from order_details
group by category;

# HAVING


-- Display categories whose total sales amount is greater than 10,000.
select category,sum(amount) as `total sales amount`
from order_details
group by category
having sum(amount) > 10000;

-- Display sub-categories whose average profit is greater than 150.

select `Sub-category`, avg(profit) as `average profit`
from order_details
group by `Sub-category`
having avg(profit) > 50;

# JOINS (Very Important)

-- Join **List of Orders** and **Order Details** to display:

# Order ID
# Customer Name
# Category
# Amount

select lo.Order_ID,
lo.CustomerName,
	od.Category,
	od.amount
    from list_of_orders as lo
    join order_details as od
    on lo.Order_ID= od.`Order ID`;  #since order ID has space we will have to use ` ` as identifiers

describe Order_details;
describe list_of_orders;

-- Find the total sales amount for each customer by joining both tables.
select lo.customerName,
		sum(od.amount) 
from list_of_orders as lo
join order_details as od
on lo.Order_ID = od.`Order ID`
group by lo.customerName;
