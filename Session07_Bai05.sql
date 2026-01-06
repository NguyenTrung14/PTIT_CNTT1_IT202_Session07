drop database if exists ss7_ex5;
create database ss7_ex5;
use ss7_ex5;

create table customers(
	customer_id int primary key,
    full_name varchar(255) not null,
    email varchar(255) not null
    
)ENGINE=InnoDB;

create table orders(
	order_id int not null,
    customer_id int not null,
    order_date date not null,
    total_amount decimal(10,2) not null,
    primary key(order_id, customer_id),
    foreign key (customer_id) references customers(customer_id)
    on update cascade
    on delete cascade
    
)ENGINE=InnoDB;

insert into customers (customer_id, full_name, email)
values (1, 'Nguyen Van A', 'a@gmail.com'),
(2, 'Nguyen Van B', 'b@gmail.com'),
(3, 'Nguyen Van C', 'c@gmail.com'),
(4, 'Nguyen Van D', 'd@gmail.com'),
(5, 'Nguyen Van E', 'e@gmail.com'),
(6, 'Nguyen Van F', 'f@gmail.com'),
(7, 'Nguyen Van G', 'g@gmail.com');

insert into orders (order_id, customer_id, order_date, total_amount)
values (101, 1, '2026-01-01', 150000.00),
(102, 2, '2026-01-02', 230000.50),
(103, 3, '2026-01-03', 99000.99),
(104, 1, '2026-01-04', 450000.00),
(105, 4, '2026-01-05', 120000.00),
(106, 5, '2026-01-06', 780000.75),
(107, 6, '2026-01-07', 300000.00);

select full_name from customers where customer_id in 
(select customer_id from orders where 
(select sum(total_amount) from orders where orders.customer_id = customers.customer_id) = 
(select max(total_sum) from (select sum(total_amount) as total_sum from orders group by customer_id) as temp));
