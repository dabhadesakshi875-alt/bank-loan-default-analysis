create database berka;
use berka;
## account table
create table account(
account_id int primary key,
district_id int,
frequency varchar(50),
date date);

## card table
create table card(
card_id int primary key,
disp_id int,
type varchar(20),
issued datetime);

## client table 
create table client(
client_id int primary key,
birth_number char(6),
district_id int);

## disp table
create table disp(
disp_id int primary key,
client_id int,
account_id int,
type varchar(25));

## district table
create table district(
district_id int primary key,   -- A1
district_name varchar(50),      -- A2
region varchar(50),            -- A3
inhabitants int,               -- A4
munic_under_500 int,             -- A5
munic_500_1999 INT,               -- A6
munic_2000_9999 INT,              -- A7
munic_over_10000 INT,             -- A8
cities int,                         -- A9
urban_ratio decimal(4,1) ,              -- A10
avg_salary int,                       -- A11
unemployment_95 decimal(4,2) ,             -- A12
unemployment_96 decimal(4,2)  ,             -- A13
entrepreneurs_per_1000 int  ,                  -- A14
crimes_95 int ,                              -- A15
crimes_96 int      );                            -- A16    


## loan table 
create table loan(
loan_id int primary key,
account_id int,
date date,
amount DECIMAL(10,2),
duration INT,          -- in months
payments DECIMAL(10,2),
status CHAR(1)
);


## orders table
create table orders(
order_id INT PRIMARY KEY,
account_id INT,
bank_to CHAR(2),
account_to VARCHAR(20),   -- an identifier, so stored as text
amount DECIMAL(10,2),
k_symbol VARCHAR(20)
);

##trans table
create table trans(
trans_id INT PRIMARY KEY,
account_id INT,
trans_date DATE,
type VARCHAR(10),
operation VARCHAR(20),
amount DECIMAL(12,2),
balance DECIMAL(12,2),
k_symbol VARCHAR(20),
bank CHAR(2),
partner_account VARCHAR(20) );









