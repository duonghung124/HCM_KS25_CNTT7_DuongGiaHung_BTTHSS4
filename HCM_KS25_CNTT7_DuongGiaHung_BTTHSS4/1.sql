create database ShopManager;
use ShopManager;

create table Categories(
	category_id int primary key auto_increment,
    category_name varchar(50) not null
);

create table Products(
	product_id int primary key auto_increment,
    product_name varchar(50) not null,
    price decimal(20,4),
    stock int,
    category_id int,
    foreign key (category_id) references Categories(category_id)
);

insert into Categories (category_id,category_name)
values 
(1,'Điện tử'),
(2,'Thời trang');
select * from Categories;

insert into Products ( product_name, price, stock,category_id)
values 
('iphone 15',25000000,10,1),
('samsung s23',20000000,5,1),
('ao so mi nam',500000,50,2),
('giay the thao',1200000,20,2);


update Products
set price = 26000000
where product_id = 1;

delete from Products
where product_id = 4;
delete from Products
where price < 1000000;

select * from Products;
select stock > 15 
from Products;
