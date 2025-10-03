drop table product
drop table retail_store
create table retail_store(
customer_id serial primary key,
customer_name varchar,
logdate date

)

create table product(
product_id serial primary key,
product_name varchar,
price int,
quantity int,
customer_id int,

FOREIGN key(customer_id ) REFERENCES retail_store (customer_id)
)


insert into retail_store(customer_id, customer_name, logdate) values
( 01, 'vaibhav', '2022-03-11'),
(02, 'rani', '2025-08-23'),
(03, 'vishal', '2021-04-18'),
(04, 'vaibhav', '2025-11-22'),
(05, 'ankita', '2024-01-03')

select * from retail_store

insert into product( product_id, product_name, price, quantity, customer_id)values
(101, 'Laptop', 55000.00, 2, 01),
(102, 'Smartphone', 25000.00, 1, 02),
(103, 'Headphones', 1500.00, 3, 03),
(104, 'Washing Machine', 32000.00, 1, 04),
(105, 'T-shirt', 799.00, 5, 05)


select * from retail_store as rs
inner join product as pr
on rs.customer_id = pr.customer_id


select * from retail_store as rs
left join product as pr
on rs.customer_id = pr.customer_id


select * from retail_store as rs
right join product as pr
on rs.customer_id = pr.customer_id


select * from retail_store as rs
inner join product as pr
on rs.customer_id = pr.customer_id


