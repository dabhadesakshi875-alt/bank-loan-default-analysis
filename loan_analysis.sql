-- Analysis of Berka Dataset
-- 1) To check how many loans go bad using loans table
-- codes used in status column of loans table represent
--  A =	Finished, fully paid	Good
-- B =	Finished, not paid	Bad
-- C = 	Running, no problems so far	Good
-- D =	Running, client in debt	Bad

use berka;
select * from loan;

select status , count(*) as loans, Round( count(*)/(select count(*) from loan)*100 ,2)As percentage
from loan
group by status
order by status;    -- finding percentage of loans in each status category

select min(amount),max(amount) from loan;
select 
CASE 
when amount<=100000 then '1) upto 100K'
when amount<=200000 then '2)  100K to 200K'
when amount<=300000 then '3) 200K to 300K'
else '4) above 300K'
end as amount_group,
SUM(status ='A') AS Category_A,
SUM(status ='B') AS Category_B,
SUM(status ='C') AS Category_C,
SUM(status ='D') AS Category_D,
sum(status IN('A','B')) AS good_loans,
SUM(status IN ('B','D')) AS bad_loans,
count(*) as total_loans,
round(avg(status in ('B','C'))*100,2) as default_rate 
from loan
group by amount_group
order by amount_group;  
-- finding loan default rate according to amount_group

select 
case
when duration <=24 then 'short term'
when duration <=36 then 'medium term'
else 'long term'
end as loan_term,
SUM(status ='A') AS Category_A,
SUM(status ='B') AS Category_B,
SUM(status ='C') AS Category_C,
SUM(status ='D') AS Category_D,
sum(status IN('A','B')) AS good_loans,
SUM(status IN ('B','D')) AS bad_loans,
count(*) as total_loans,
round(avg(status in ('B','C'))*100,2) as default_rate 
from loan
group by loan_term
order by loan_term;
-- finding loan default rate according to loan term

SELECT
  CASE
    WHEN payments <= 2500 THEN '1. Up to 2.5K'
    WHEN payments <= 5000 THEN '2. 2.5K to 5K'
    WHEN payments <= 7500 THEN '3. 5K to 7.5K'
    ELSE '4. Above 7.5K'
  END AS payment_group,
  COUNT(*) AS total_loans,
  ROUND(AVG(status IN ('B','D')) * 100, 1) AS default_rate
FROM loan
GROUP BY payment_group
ORDER BY payment_group;
-- finding whether higher monthly installments are riskier or not





