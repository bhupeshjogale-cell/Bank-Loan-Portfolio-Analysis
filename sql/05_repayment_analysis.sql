--Q7-How much principal and interest has LendingClub collected from borrowers.
with total_collection as (
select
      sum(total_rec_prncp) as total_principal_amount,
      sum(total_rec_int) as total_interest_collection,
      sum(total_rec_late_fee) as total_late_fee,
      sum(total_pymnt) as total_payment_received,
      sum(funded_amnt) as total_funded_amount
from raw_loan_data
),

final_total_collection as (
select
     total_principal_amount,
     total_interest_collection,
     total_late_fee,
     total_payment_received,
     total_funded_amount,
Round(
(
total_interest_collection/
NULLIF(total_payment_received,0)
)*100,
2
) 
as 
   interest_contribution,
  
Round(
(
total_principal_amount/
NULLIF(total_funded_amount,0)
)*100,
2
)
as 
   principal_recovery_percentage
from total_collection
)

select *
from final_total_collection
;

--Q8-How much money has LendingClub recovered from charged-off loans?
select
      count(id) as total_loan,
      sum(recoveries) as total_amnt_recover,
round(
sum(collection_recovery_fee)::numeric,2
) 
as 
   total_col_rec_fee,

round(
(sum(recoveries) - sum(collection_recovery_fee))::numeric,
2
)
as 
   net_recovery
from raw_loan_data
    where loan_status = 'Charged Off'
;
