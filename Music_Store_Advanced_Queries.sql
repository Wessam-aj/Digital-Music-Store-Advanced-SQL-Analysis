-- ======================================================================
-- Digital Music Store: Advanced SQL Business Analysis (Google BigQuery)
-- ======================================================================

-- ----------------------------------------------------------------------
-- Query 1: Top-Selling and Most Profitable Music Genres (Multi-Table JOINs)
-- ----------------------------------------------------------------------

select
  gen.Name,
  sum(line.Quantity) as qun,
  round(sum(line.Quantity*line.UnitPrice),1) as tot
from
  `wessam-first-try.Chinook_Database.InvoiceLine` as line
inner join
  `wessam-first-try.Chinook_Database.Invoice` as voice
  on line.InvoiceId=voice.InvoiceId
inner join
  `wessam-first-try.Chinook_Database.Track` as trk
  on line.TrackId=trk.TrackId
inner join 
  `wessam-first-try.Chinook_Database.Genre` as gen
  on trk.GenreId=gen.GenreId
group by gen.Name
order by qun desc

-- ----------------------------------------------------------------------
-- Query 2: Identifying the Top Spending Customer per Country (Window Functions & Partitioning)
-- ----------------------------------------------------------------------
with
  rank_cus as
  (
select
  cus.FirstName,
  cus.LastName,
  cus.Email,
  round(sum(voice.Total),1) as tot,
  cus.Country,
  row_number() over ( partition by cus.Country order by round(sum(voice.Total),1) desc) as rankk
from
  `wessam-first-try.Chinook_Database.Customer` as cus
inner join 
  `wessam-first-try.Chinook_Database.Invoice` as voice on
  cus.CustomerId=voice.CustomerId
group by 
  cus.FirstName,cus.Country,cus.LastName,cus.Email
order by 
  cus.Country asc
  )
select
  *
from 
  rank_cus
where rankk = 1

-- ----------------------------------------------------------------------
-- Query 3: Sales Force Performance & Percentage of Total Corporate Revenue (Multiple CTEs & Cross Joins)
-- ----------------------------------------------------------------------

with emp_salse as
  (
select
  emp.EmployeeId,
  emp.FirstName,
  round(sum(line.UnitPrice*line.Quantity),1) as salse
from
  `wessam-first-try.Chinook_Database.Employee` as emp
inner join `wessam-first-try.Chinook_Database.Customer` as cus on
  emp.EmployeeId=cus.SupportRepId
inner join `wessam-first-try.Chinook_Database.Invoice` as voice on
  cus.CustomerId=voice.CustomerId
inner join `wessam-first-try.Chinook_Database.InvoiceLine` as line on
  voice.InvoiceId=line.InvoiceId
group by emp.EmployeeId,emp.FirstName
order by salse desc
  ),

tot_salse as
  (
select
  round(sum(Quantity*UnitPrice),1) as toot
from
  `wessam-first-try.Chinook_Database.InvoiceLine`
  )
select 
  round((emp_salse.salse/tot_salse.toot)*100,1) as percent,
  emp_salse
from emp_salse
cross join tot_salse

-- ----------------------------------------------------------------------
-- Query 4: Month-over-Month (MoM) Revenue Growth and Volatility (Time-Series & LAG Function)
-- ----------------------------------------------------------------------
with monthly_salse as
  (
select
  datetime_trunc(InvoiceDate,month) as months,
  round(sum(Total),1) as tot,
from
  `wessam-first-try.Chinook_Database.Invoice` as voice
group by months
order by months asc
  )

select
  monthly_salse.months,
  monthly_salse.tot,
  lag(monthly_salse.tot) over (order by monthly_salse.months) as previous_month_sales,
  round(((monthly_salse.tot-lag(monthly_salse.tot) over (order by monthly_salse.months))/lag(monthly_salse.tot) over (order by monthly_salse.months))*100,1) as growth_percent
from
  monthly_salse
