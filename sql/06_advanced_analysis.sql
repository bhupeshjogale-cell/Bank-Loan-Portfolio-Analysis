--Q9-Which loan grades have the highest outstanding principal?
select
      grade,
      count(*) filter 
	       (where out_prncp > 0) 
	           as loan_with_outstanding_balance,
      sum(out_prncp) as total_out_prncp,
      SUM(SUM(out_prncp)) OVER () as grand_out_prncp,
round (
(
  sum(out_prncp)::numeric/
  sum(sum(out_prncp)) over ()
  )*100,
  2
) 
as 
  grade_percentage
    from 
  raw_loan_data
group by 
     grade
order by total_out_prncp DESC;

--Q10-How does loan performance vary across issue years?
with yearly_loan_performance as (
select
      extract(year from issue_d) as year,
      count(id) as total_loan,
      sum(
	     case
	          when loan_status 
	  in ('Fully Paid','Does not meet credit policy.Status:Fully Paid') 
	      then 1 else 0 end)
	as total_fully_paid,
	
     sum(
	    case when loan_status 
	in ('Charged Off','Does not meet credit policy.Status:Charged Off') 
	      then 1 else 0 end) 
    as total_charged_off
from 
       raw_loan_data
group by year
),

percentage_calculation as (
select
      year,
      total_loan,
      total_fully_paid,
      total_charged_off,
round (
(
   total_charged_off::numeric/
   NULLIF(total_fully_paid + total_charged_off,0)
)*100,
2
) 
as charge_off_rate,

round (
(
  total_fully_paid::numeric/
nullif (total_fully_paid+total_charged_off,0)
)*100,
2
)
as fully_paid_rate
   from
   yearly_loan_performance
)
select *
from percentage_calculation;
