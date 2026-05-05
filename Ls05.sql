create database session02_05;
use session02_05;

create table customers (
    customer_id int primary key,
    customer_name varchar(100) not null
);

create table wallet (
    wallet_id int primary key,
    customer_id int not null unique, 
    balance decimal(10,2) not null default 0 check (balance >= 0), 
    foreign key (customer_id) references customers(customer_id)
);

create table transactions (
    transaction_id int primary key,
    wallet_id int not null,
    trans_type enum ('deposit','withdraw','payment'),
    amount decimal(10,2) not null check (amount > 0), 
    trans_date timestamp not null default(current_timestamp()),
    status enum ('pending','success','failed'),
    foreign key (wallet_id) references wallet(wallet_id)
);
