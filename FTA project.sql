USE ft_analysis;

SELECT * FROM `finance dataset`;

DESC `finance dataset`;

ALTER TABLE `finance dataset` rename column ï»¿Transaction_ID to Transaction_ID;

UPDATE `finance dataset` SET Transaction_Amount = 0 WHERE Transaction_Amount IS NULL;

ALTER TABLE `finance dataset` ADD COLUMN New_Timestamp timestamp;

update`finance dataset` SET New_Timestamp = str_to_date(`Timestamp`,' %m/%d/%Y %H:%i');

alter table `finance dataset` drop column `Timestamp`;

alter table `finance dataset` CHANGE New_Timestamp `Timestamp` TIMESTAMP;

alter table `finance dataset` rename column `Timestamp` to transaction_date;

UPDATE `finance dataset` SET transaction_date = DATE(transaction_date);

alter table `finance dataset` modify transaction_date DATE;

UPDATE `finance dataset` set transaction_date = date(transaction_date);

select transaction_date,
sum(daily_transaction_count) as trans_count,
sum(transaction_amount) as total_trans
from `finance dataset` group by transaction_date; -- req1

/* 2.High-Risk Transactions Identification */
SELECT Transaction_ID, User_ID, Transaction_Amount, Risk_Score, IP_Address_Flag FROM `finance dataset` where IP_Address_Flag = 1;

/* 3.Fraud Rate by Transaction Type */
select transaction_type, 
count(*) as total_transactions,
sum(case when fraud_label =1 then 1 else 0 end) as fradulent_transactions,
sum(case when fraud_label =1 then 1 else 0 end) * 100.0 / count(*) as fraud_rate_percentage
from `finance dataset` 
group by transaction_type;

/* 4.Top Spending Users */
SELECT User_ID, 
sum(transaction_amount) as tot_txn,
count(transaction_amount) as txn_count,
avg(transaction_amount) as txn_avg
from  `finance dataset`
group by user_id
order by tot_txn desc
limit 10;

/* 5. weekend vs weekday */
SELECT
    CASE 
        WHEN Is_Weekend = 1 THEN 'Weekend'
        ELSE 'Weekday'
    END AS day_type,

    COUNT(*) AS transaction_count,
    SUM(Transaction_Amount) AS total_amount,
    AVG(Transaction_Amount) AS avg_amount
FROM `finance dataset`
GROUP BY Is_Weekend; -- weekday transactions is greater than weekend transactions


/* 6. Merchant Category Revenue Contribution*/
select merchant_category, 
sum(transaction_amount) as total_revenue,
count(transaction_amount) as transaction_count,
avg(transaction_amount) as average_transaction_amount
from `finance dataset`
group by merchant_category
order by total_revenue desc;

/* 7. Device-Type Fraud Comparison */
select device_type,
count(*) as total_transactions,
sum(case when fraud_label = 1 then 1 else 0 end) as fradulent_transactions,
sum(case when fraud_label = 1 then 1 else 0 end) * 100.0/ count(*) as fraud_rate
from `finance dataset`
group by device_type
order by fraud_rate desc;

/* 8. Card Age Risk Analysis */
select Transaction_ID, User_ID, Card_Age, Risk_Score
from `finance dataset` 
where card_age > 3
AND failed_transaction_count_7d > 5; -- there is no failed_transaction_count_7d > 5

select count(*) from `finance dataset` where failed_transaction_count_7d > 5; -- for checking failed transactions > 5


/* 9. Distance-Based Risk Flagging */
select User_ID, Transaction_ID, transaction_Distance, Fraud_Label 
from `finance dataset` 
where transaction_Distance > 200.0
and previous_fraudulent_activity = 1;


/* 10. Transaction Amount Categorization */
select 
case
 when transaction_amount < 100 then "low_value" 
 when transaction_amount between 100 and 1000 then "medium_value"
 else "high_value"
 end as amount_category,
 count(*) as transaction_count,
 sum(Transaction_amount) as total_amount
 from `finance dataset`
 group by amount_category;






