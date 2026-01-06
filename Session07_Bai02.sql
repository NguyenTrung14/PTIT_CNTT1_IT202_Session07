drop database if exists ss7_ex2;
create database ss7_ex2;
use ss7_ex2;

create table products(
	product_id int primary key,
    product_name varchar(255) not null,
    price decimal(10,2) not null
    
)ENGINE=InnoDB;

create table order_items(
	order_id int not null,
    product_id int not null,
    quantity int not null,
    primary key( order_id, product_id),
    foreign key (product_id) references products(product_id)
    on update cascade 
    on delete cascade
    
)ENGINE=InnoDB;

insert into products (product_id, product_name, price)
values (1, 'Tai nghe Bluetooth', 500000.00),
(2, 'Ban phim co', 1200000.00),
(3, 'Chuot gaming', 800000.00),
(4, 'Man hinh 24 inch', 3500000.00),
(5, 'Laptop van phong', 15000000.00);

insert into order_items (order_id, product_id, quantity)
values (1001, 1, 2),
(1001, 3, 1),
(1002, 2, 1),
(1003, 1, 1),
(1003, 4, 2),
(1004, 5, 1);

select product_name from products where product_id in (select product_id from order_items);
