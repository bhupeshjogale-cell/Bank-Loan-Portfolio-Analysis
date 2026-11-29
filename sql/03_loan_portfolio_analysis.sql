--Q1-How many loans were issued in each year, and how much total funding did each year receive?
select 
     extract(year from issue_d) as year,
     count(id) as count_id,
     sum(funded_amnt) as total_funded_amnt
     from raw_loan_data
group by 
     extract(year from issue_d)
   order by year DESC;

--Q-2How much did loan funding increase or decrease compared with the previous year?
with previous_year_funded_amnt as (
select
     extract(year from issue_d) as year,
     sum(funded_amnt) as current_total_funded_amount
  from raw_loan_data
group by extract(year from issue_d )
),

funding_comparison as (
select 
      year,
      current_total_funded_amount,
      lag(current_total_funded_amount) 
over 
      (order by year ASC)
  as previous_year_funded_amount
from 
     previous_year_funded_amnt
),

growth_percentage as (
select
     year,
     current_total_funded_amount,
     previous_year_funded_amount,
ROUND(
((current_total_funded_amount - previous_year_funded_amount)
/ 
nullif(previous_year_funded_amount,0) * 100)::numeric,
2 
)as 
  YOY_growth_percentage
from funding_comparison
)

select
     year,
     current_total_funded_amount,
     previous_year_funded_amount,
     YOY_growth_percentage
 from growth_percentage; 

--Q3-Which loan grades receive the highest total funding?
with total_amount as(
select
      grade,
      count(id) as total_loan,
      sum(funded_amnt) as total_funded_amnt
from  raw_loan_data 
   group by grade
),

loan_rank as (
select
      grade,
      total_loan,
       total_funded_amnt,
dense_rank () over 
           (order by total_funded_amnt DESC)
      as loan_grade_rank
    from total_amount
)
select *
from loan_rank
;
