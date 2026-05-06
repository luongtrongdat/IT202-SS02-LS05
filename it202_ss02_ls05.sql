CREATE DATABASE it202_ss02_ls05;
USE it202_ss02_ls05;

CREATE TABLE customers (
    customer_id int primary key,
    customer_name varchar(100) not null
);

CREATE TABLE wallet (
    wallet_id int primary key,
    customer_id int not null unique, 
    balance decimal(18,2) not null default 0 check (balance >= 0), 
    foreign key (customer_id) references customers(customer_id)
);

CREATE TABLE transactions (
    transaction_id int primary key,
    wallet_id int not null,
    trans_type enum ('deposit','withdraw','payment') not null,
    amount decimal(10,2) not null check (amount > 0), 
    trans_date timestamp not null default(current_timestamp),
    status enum ('pending','success','failed'),
    foreign key (wallet_id) references wallet(wallet_id)
);