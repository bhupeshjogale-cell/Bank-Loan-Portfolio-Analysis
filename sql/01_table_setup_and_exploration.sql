CREATE TABLE raw_loan_data (
    collection_recovery_fee NUMERIC,
    delinq_2yrs INTEGER,
    dti NUMERIC,
    emp_length TEXT,
    fico_range_high INTEGER,
    fico_range_low INTEGER,
    funded_amnt NUMERIC,
    funded_amnt_inv NUMERIC,
    grade TEXT,
    home_ownership TEXT,
    id BIGINT PRIMARY KEY,
    installment NUMERIC,
    int_rate NUMERIC,
    issue_d DATE,
    last_pymnt_amnt NUMERIC,
    last_pymnt_d DATE,
    loan_amnt NUMERIC,
    loan_status TEXT,
    out_prncp NUMERIC,
    purpose TEXT,
    recoveries NUMERIC,
    sub_grade TEXT,
    term TEXT,
    total_acc INTEGER,
    total_pymnt NUMERIC,
    total_rec_int NUMERIC,
    total_rec_late_fee NUMERIC,
    total_rec_prncp NUMERIC,
    verification_status TEXT
);

select count(*)
from raw_loan_data;

--Inspect column data types
select
column_name,
data_type,
ordinal_position
from 
  information_schema.columns
where 
    table_name = 'raw_loan_data'
 AND table_schema = 'public'
   ORDER BY 
       ordinal_position;;
