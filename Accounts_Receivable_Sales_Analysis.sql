
-- show all corporate customers with their city--
select customer_name,city
from customers
where customer_type = "corporate"; 

-- show invoices with an amount above 150000--
select* from invoices
where amount>150000
order by amount desc;

-- list all UPI payments from oldest to newest--
select * from payments
where payment_mode = "UPI"
order by payment_date asc;

-- show invoices due in the first half of 2026--
select * from invoices
where due_date between "2026-01-01" and "2026-06-30"; 

-- show total billing per city,highest first--
  select c.city,sum(i.amount) as total_billing
  from invoices i 
  join customers c 
  on i.customer_id = c.customer_id
  group by c.city
  order by total_billing desc;
  
-- show payment collected by payment mode--
  select payment_mode,
         count(*) as no_of_payments,
         sum(amount_paid) as total_collection
   from payments
   group by payment_mode
   order by total_collection desc;
   
-- show sales reps with total sales above 500000--
   select s.rep_name,region,sum(i.amount) as total_sales
   from sales_reps s 
   join invoices i 
   on s.rep_id = i.rep_id
   group by s.rep_id,rep_name,region
   having sum(i.amount) > 500000
   order by total_sales desc;
   
-- count the number of customers by customer type--
   select customer_type,count(*) as total_customers
   from customers
   group by customer_type;
   
-- CTE: Show the outstanding amount per city--
    with paid as (       
select invoice_id,sum(amount_paid) as     
total_paid       
from payments      
group by invoice_id
)
select c.city,       
sum(i.amount - coalesce(p.total_paid,0))as 
outstanding 
from invoices i 
join customers c  
on i.customer_id = c.customer_id
left join paid p 
on i.invoice_id = p.invoice_id 
group by c.city
order by outstanding desc;

-- stored procedure:show invoices for a given year--
   drop procedure if exists invoices_by_year;
   DELIMITER / /
   create procedure invoices_by_year (in invoice_year int)
   begin 
		select* from invoices
        where year(invoice_date) = invoice_year
        order by invoice_date;
 end / /
 DELIMITER ;
 call invoices_by_year(2026);
 
-- show unpaid or partly paid invoices with the outstanding amount:--
 select i.invoice_id,amount,
		coalesce(sum(p.amount_paid), 0) as amount_paid,
        i.amount - coalesce(sum(p.amount_paid),0) as outstanding
 from invoices i
 left join payments p 
 on i.invoice_id = p.invoice_id
 group by i.invoice_id,amount
 having outstanding > 0;
 
-- Window Function: Rank sales reps by total sales--
select s.rep_name, sum(i.amount) as    
total_sales,
rank() over (order by 
sum(i.amount) desc) as sales_rank
from sales_reps s
join invoices i  
on s.rep_id = i.rep_id
group by s.rep_id, s.rep_name;