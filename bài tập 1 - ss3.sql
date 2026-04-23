/* Đoạn code trên đã thiết where sau khi sài update, vì không có where
dẫn đến việc update toàn bộ mã hàng của siêu thị đều giảm giá */

create database baitap1_ss3;
use baitap1_ss3;

drop table if exists products;

create table products (
	product_id int primary key,
    product_name varchar(100) not null,
    product_category varchar(50),
    originalPrice decimal(18,2)
);

insert into products(product_id, product_name, product_category, originalPrice)
values (1, 'Iphone 15', 'Electronics', 2000000),
		(2, 'Samsung Refrigerator', 'Electronics', 15000000),
        (3, 'Mikl', 'Food', 10000),
        (4, 'Aquafian', 'Food', 50000);
        
update products 
set originalPrice = originalPrice * 0.9 where product_category = 'Electronics' and product_id > 0;