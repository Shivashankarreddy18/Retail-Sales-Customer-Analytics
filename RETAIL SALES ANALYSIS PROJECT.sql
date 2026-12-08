use sales;

select * from Customers
select * from Orders
 
-- Check records containing NULL values from both tables

select *from Customers 
where Customer_ID is null 
or Name is null
or Email is null 
or Phone is null
or Country is null;


select * from Orders
where Order_ID is null 
or Customer_ID is null 
or Book_ID is null
or Order_Date is null
or Quantity is null
or Total_Amount is null;

-- Delete rows containing NULL values or blank strings

delete from Customers 
where Customer_ID is null 
or Name is null
or Email is null 
or Phone is null
or Country is null;

select * from Customers

delete from Orders
where Order_ID is null 
or Customer_ID is null 
or Book_ID is null
or Order_Date is null
or Quantity is null
or Total_Amount is null;

select * from Orders
 


-- ============================================================
--- DATA ANALYSIS & BUSINESS QUESTIONS
-- ============================================================

---1.Check duplicate email addresses

select Email,COUNT(*) as duplicate_emails
from Customers 
group by Email
having COUNT(*)>1;

---2.Check duplicate names

select Name,COUNT(*) as duplicate_names
from Customers 
group by Name
having COUNT(*)>1;

---3.Write a SQL query to display the details of all customers from India. 

select name
from Customers
where Country='India'

--4. Write a SQL query to find all orders placed during the year 2024

select * from Orders 
where year(Order_Date)='2024';

--5. Write a SQL query to find orders where the total amount is greater than 500.

select * from Orders
where Total_Amount>500;

---6. Write a SQL query to find the number of customers in each country.

select Country,COUNT(Customer_ID) AS TOTAL_CUSTOMERS
from Customers
GROUP BY Country;

---6. Write a SQL query to find orders where the quantity is greater than 5.

select *from Orders
where Quantity>5;

---7. Write a SQL query to find the top 10 customers based on their total spending.

select top 10 
c.Customer_ID,c.Name,SUM(o.Total_Amount) as total_amount
from Customers as c
inner join Orders as o
on c.Customer_ID=o.Customer_ID
group by c.Customer_ID,c.Name
order by total_amount desc;

---8. Write a SQL query to find customers who have never placed an order.

select c.Customer_ID,c.Name,c.Country,c.Email
from Customers as c
left join Orders as o
on c.Customer_ID=o.Customer_ID
where o.Order_ID is null;

---9.Find the top 10 books based on quantity sold and revenue.

select top 10
Book_ID,SUM(Quantity) as quantity_solds,SUM(Total_Amount) as total_revenue
from Orders
group by Book_ID
order by quantity_solds,total_revenue desc;

--10.Write a SQL query to rank customers based on their total spending

with rank_customers as(
select  c.Customer_ID,c.Name,SUM(o.Total_Amount) as total_spending
from Customers as c
join Orders as o
on c.Customer_ID=o.Customer_ID
group by c.Customer_ID,c.Name
)
select 
Customer_ID,Name,DENSE_RANK() over (order by total_spending) as rnk
from rank_customers

---11.write a query average order value of each customer

select  c.Customer_ID,c.Name,SUM(o.Total_Amount)/COUNT(o.Order_ID)  avg_order_value
from Customers as c
join Orders as o
on c.Customer_ID=o.Customer_ID
group by c.Customer_ID,c.Name

---12.Write a SQL query to find customers whose total spending is greater than the average customer spending. Display Customer_ID, Name, and Total_Spendiwith 
  
with customer_Spending as (
select  c.Customer_ID,c.Name,SUM(o.Total_Amount) as total_spending
from Customers as c
join Orders as o
on c.Customer_ID=o.Customer_ID
group by c.Customer_ID,c.Name
)
select * from Customer_Spending 
where total_spending >(select AVG(total_spending) from Customer_Spending)
)

---13.Write a SQL query to find customers who have placed more than 3 orders

select  Customer_ID,COUNT(*) as total_customers
from Orders
group by Customer_ID
having COUNT(*)>3;

--14.Write a SQL query to find the country that generates the highest revenue

SELECT TOP 1
    c.Country,
    SUM(o.Total_Amount) AS Total_Revenue
FROM Customers AS c
JOIN Orders AS o
    ON c.Customer_ID = o.Customer_ID
GROUP BY c.Country
ORDER BY Total_Revenue DESC;

---15.. Write a SQL query to calculate monthly revenue and the total number of orders for each month.

SELECT
    EOMONTH(TRY_CONVERT(DATE, Order_Date, 101)) AS Order_Month,
    SUM(Total_Amount) AS Monthly_Revenue,
    COUNT(Order_ID) AS Total_Orders
FROM Orders
GROUP BY
    EOMONTH(TRY_CONVERT(DATE, Order_Date, 101))
ORDER BY Order_Month;




-- ============================================================
-- END OF RETAIL SALES ANALYSIS PROJECT
-- ============================================================
