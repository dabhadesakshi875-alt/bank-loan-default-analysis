use berka;

-- Import data using "TABLE DATA IMPORT WIZARD"
select * from client;
select * from disp;
select * from account;

-- data import into card table
truncate table card;

SET GLOBAL local_infile = 1;
SHOW VARIABLES LIKE 'local_infile';  -- should show ON
use berka;
LOAD DATA LOCAL INFILE 'C:/Users/dabha/Downloads/card.csv'INTO TABLE card
FIELDS terminated by ';' OPTIONALLY enclosed by '"'
LINES terminated by '\r\n' ignore 1 ROWS
(card_id, disp_id, type, @d)
SET issued = STR_TO_DATE(@d,'%y%m%d %H:%i:%s');

select * from card;

select * from district;

-- data import into loan table
use berka;
LOAD DATA LOCAL INFILE 'C:/Users/dabha/Downloads/loan.csv' into table loan
FIELDS TERMINATED BY ';' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n' ignore 1 rows
(loan_id, account_id, @d, amount, duration, payments, status)
SET `date` = STR_TO_DATE(@d,'%y%m%d');

select * from loan;

select * from orders;

-- data import into trans table
USE BERKA;
LOAD DATA LOCAL INFILE 'C:/Users/dabha/Downloads/trans.csv' INTO TABLE TRANS
FIELDS TERMINATED BY ';' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n' IGNORE 1 ROWS
(trans_id, account_id, @d, type, @op, amount, balance, @k, @b, @a)
SET trans_date = STR_TO_DATE(@d,'%y%m%d'),
    operation = NULLIF(@op,''), k_symbol = NULLIF(TRIM(@k),''),
    bank = NULLIF(@b,''), partner_account = NULLIF(@a,'');

SELECT * FROM TRANS;




