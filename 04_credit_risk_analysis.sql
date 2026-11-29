--Q4-Which loan grades have the highest charge-off rates?
with total_comparison as (
select
     grade,
     sum(
	case 
	  when loan_status 
	     in ('Charged Off','Does not meet credit policy.Status:Charged Off') 
	then 1 else 0 end ) 
	   as total_charged_off,

    sum(
  case 
    when loan_status 
	   in ('Fully Paid','Does not meet credit policy.Status:Fully Paid') 
then 1 else 0 end) 
     as total_fully_paid
from
   raw_loan_data
group by grade
),

final_comparision as (
select
     grade,
     total_charged_off,
     total_fully_paid,
ROUND(
(
 total_charged_off::numeric /
NULLIF(total_charged_off + total_fully_paid, 0)
) * 100,
2
) 
as charge_off_rate
     from total_comparison
)
select*
From final_comparision
order by charge_off_rate DESC;

--Q5-Which loan purposes have the highest charge-off rates?
with total_comparison_purpose as (
select
     purpose,
    sum(
	  case
   when loan_status 
	in ('Charged Off','Dose not meet credit policy.Status:Charged Off') 
	   then 1 else 0 end )
as
   total_charged_off,

   sum(
     case
    when loan_status 
	 in ('Fully Paid','Dose not meet credit policy.Status:Fully Paid') 
	   then 1 else 0 end) 
as 
   total_fully_paid
      from raw_loan_data
group by purpose
),

final_comparision_purpose as (
select
     purpose,
     total_charged_off,
     total_fully_paid,
ROUND(
(
 total_charged_off::numeric /
NULLIF(total_charged_off + total_fully_paid, 0)
) * 100,
2
) 
   as charge_off_rate
from
    total_comparison_purpose
)
select *
from  final_comparision_purpose
order by charge_off_rate DESC;

--Q6--How does loan term (36 months vs. 60 months) affect charge-off rates?
with total_term_comparision as (
select
     term,
     sum(
	    case when loan_status 
		  in ('Charged Off', 'Does not meet credit policy.Status:Charged Off') 
		then 1 else 0 end ) 
	as 
	  total_charged_off,

sum(
    case when loan_status 
	  in ('Fully Paid', 'Does not meet credit policy.Status:Fully Paid') 
	 then 1 else 0 end) 
 as 
    total_fully_paid
from 
    raw_loan_data
group by term
),

charged_off_rate_comparision as(
select
     term,
     total_charged_off,
     total_fully_paid,
round(
(
total_charged_off::numeric/
NULLIF(total_charged_off+total_fully_paid,0)
)*100,
2
) 
  as charge_off_rate
from total_term_comparision
)
select *
from charged_off_rate_comparision
order by charge_off_rate DESC;
