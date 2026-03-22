create database bank

use bank

select * from financial_loan


--Total_Applied_Application
select count(id) Total_Applied_Application from financial_loan

--MTD Total_Applied_Application
select count(id) as Total_Application from financial_loan where month(issue_date) = 12

--PMTD Total_Applied_Application
select count(id) as Total_Application from financial_loan where month(issue_date) = 11


--Total_funded_amount
select sum(loan_amount) Total_Amount_Funded from financial_loan

--MTD Total_funded_amount
select sum(loan_amount) Total_Amount_Funded from financial_loan where month(issue_date) = 12

--PMTD Total_funded_amount
select sum(loan_amount) Total_Amount_Funded from financial_loan where month(issue_date) = 11


--Total Amount Received
select sum(total_payment) Total_Amount_collected from financial_loan

--MTD Total Amount Received
select sum(total_payment) Total_Amount_collected from financial_loan where month(issue_date) = 12

--PMTD Total Amount Received
select sum(total_payment) Total_Amount_collected from financial_loan where month(issue_date) = 11


--Average Interest Rate
select avg(int_rate)*100 as avg_int_rate from financial_loan

--MTD Average Interest Rate
select avg(int_rate)*100 as MTD_avg_int_rate from financial_loan where month(issue_date) = 12

--PMTD Average Interest Rate
select avg(int_rate)*100 as PMTD_avg_int_rate from financial_loan where month(issue_date) = 11


--Average DTI
select avg(dti)*100 AVG_dti from financial_loan

--MTD Average DTI
select avg(dti)*100 AVG_dti from financial_loan where month(issue_date) = 12

--pMTD Average DTI
select avg(dti)*100 AVG_dti from financial_loan where month(issue_date) = 11


--Good Loan Percentage
select (count(case when loan_status = 'FULLY PAID' or loan_status = 'CURRENT' then id end) * 100.0)/count(id) Good_Loan_percentage from financial_loan

--Good Loan Application
select count(id) Good_Loan_percentage from financial_loan where loan_status = 'FULLY PAID' or loan_status = 'CURRENT'

--Good Loan Funded Amount
select sum(loan_amount) Good_Loan_percentage from financial_loan where loan_status = 'FULLY PAID' or loan_status = 'CURRENT'


--bad loan percentage
select (count(case when loan_status = 'Charged Off' then id end) * 100.0) / count(id) as bad_loan_percentage from financial_loan

--bad loan application
select count(id) as bad_loan_application from  financial_loan where loan_status = 'Charged Off'

--bad loan funded amount
select sum(loan_amount) as bad_loan_amount_received from financial_loan where loan_status = 'Charged Off'

--bad loan amount received
select sum(total_payment) as bad_loan_amount_received from financial_loan where loan_status = 'Charged Off'

--DTI : Dept to intrest

--LOAN STATUS
select loan_status,
count(id) as loanCount,
sum(total_payment) as total_amount_received,
sum(loan_amount) as total_funded_amount,
avg(int_rate * 100) as interest_rate,
avg(dti * 100) as dti 
from financial_loan group by loan_status

--month
select
       loan_status,
       sum(total_payment) as mtd_total_payment_received,
       sum(loan_amount) as mtd_total_funded_amount
from financial_loan
where month(issue_date) = 12
group by loan_status

--month wise
select 
      month(issue_date) as month_number,
      datename(month,issue_date) as month_name,
      count(id) as total_loan_application,
      sum(loan_amount) as total_funded_amount,
      sum(total_payment) as total_amount_received
from financial_loan
group by month(issue_date),datename(month,issue_date) order by month(issue_date)

--state wise
select 
      address_state as state,
      count(id) as total_loan_application,
      sum(loan_amount) as total_funded_amount,
      sum(total_payment) as total_amount_received
from financial_loan
group by address_state
order by address_state

--term wise
select 
      term as term,
      count(id) as total_loan_application,
      sum(loan_amount) as total_funded_amount,
      sum(total_payment) as total_amount_received
from financial_loan
group by term
order by term

--employee length
select 
      emp_length as employee_length,
      count(id) as total_loan_application,
      sum(loan_amount) as total_funded_amount,
      sum(total_payment) as total_amount_received
from financial_loan
group by emp_length
order by emp_length

--purpose
select 
      purpose as purpose,
      count(id) as total_loan_application,
      sum(loan_amount) as total_funded_amount,
      sum(total_payment) as total_amount_received
from financial_loan
group by purpose
order by purpose

