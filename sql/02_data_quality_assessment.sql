--Check missing values (NULLs)
select
count(*)-count(issue_d) as count_issue_d_null,
count(*) - count(loan_amnt) as count_loan_amnt_null,
count(*) - count(funded_amnt) as count_funded_amnt_null,
count(*)- count (int_rate) as count_int_rate_null,
count(*)- count(loan_status) as count_int_status_null
from raw_loan_data;

--Check duplicate loan IDs
select
count(*) as count_id
from raw_loan_data
group by id
having count(id) > 1;

--Check invalid financial values
select count(*) 
from raw_loan_data
where loan_amnt <=0 or
      funded_amnt <= 0 or
      installment <= 0 or
      int_rate <= 0;

--Check date consistency
select
     issue_d,
     last_pymnt_d
from raw_loan_data
     where last_pymnt_d < issue_d;
