create database SalesManagement;
use SalesManagement;
create table Customers (
customer_id varchar(10) primary key,
full_name varchar(100) not null,
phone_number varchar(15) unique,
address varchar(255)
);
create table Product (
product_id varchar(10) primary key,
product_name varchar(100) not null,
price decimal(10,2) check(price>0),
category enum ('ThoiTrang', 'DienTu', 'GiaDung')
);
create table Orders (
customer_id varchar(10),
foreign key(customer_id) references customers(customer_id),
product_id varchar(10),
foreign key(product_id) references product(product_id),
quantity int unique default(1),
order_date date
);

insert into customers 
values 
('KH001', 'Nguyen Van A', '0901234567', 'Ha Noi'),
('KH002', 'Tran Thi B', '0902345678', 'Ho Chi Minh'),
('KH003', 'Le Van C', '0903456789', 'Da Nang'),
('KH004', 'Pham Thi D', '0904567890', 'Ha Noi'),
('KH005', 'Hoang Van E', '0905678901', 'Hai Phong');

insert into product 
values
('SP001', 'Laptop Dell', 15000.00, 'DienTu'),
('SP002', 'Ao Thun', 200.00, 'ThoiTrang'),
('SP003', 'Noi Com Dien', 800.00, 'GiaDung');

insert into Orders 
values 
('KH001', 'SP001', 1, '2023-01-10'),
('KH001', 'SP002', 2, '2023-01-12'),
('KH002', 'SP002', 5, '2023-02-01'),
('KH003', 'SP001', 1, '2023-02-15'),
('KH003', 'SP003', 2, '2023-02-20'),
('KH004', 'SP002', 3, '2023-03-05'),
('KH005', 'SP001', 1, '2023-03-10');

set sql_safe_updates = 0;

update product
set price = '1600000'
where product_id = 'SP001';

update orders
set quantity = '10'
where customer_id = 'SP002';

delete from orders
where customer_id = 'KH003' and product_id = 'SP003';

select customer_id, full_name, address
from customers
where address = 'Ha Noi';

select product_id, product_name, price 
from product 
where category = 'DienTu';

select customer_id, product_id, quantity 
from orders
where quantity >= 2;

select * from product
where product_name = 'Dien';

select * from orders 
where order_date > '2023-02-01'
order by order_date desc;

select * 
from product 
where price = (select max(price) from product);









