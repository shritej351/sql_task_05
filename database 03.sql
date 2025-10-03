drop table shopping
drop table buyer

create table buyer(
cart_id serial primary key,
name varchar,
phone_no text
)

create table shopping(
shop_name varchar primary key,
address varchar,
pro_name varchar,
logdate date,
cart_id int,

FOREIGN key (cart_id ) REFERENCES buyer (cart_id)

)

insert into buyer ( cart_id, name, phone_no) values
(1, 'Varun Sharma', '9876543210'),
(2, 'Amit Sharma', '9123456780'),
(3, 'Neha Verma', '9988776655'),
(4, 'Raju Bhagat', '7634902610');

insert into shopping( shop_name, address, pro_name, logdate, cart_id)values
('SuperMart', '123 MG Road, Mumbai', 'Laptop', '2025-10-01', 1),
('ElectroStore', '45 Park Street, Kolkata', 'Smartphone', '2025-10-02', 2),
('FashionHub', '78 Brigade Road, Bangalore', 'T-Shirt', '2025-10-03', 3),
('HomeEssentials', '12 Connaught Place, Delhi', 'Microwave', '2025-10-04', 2),
('GadgetWorld', '56 Marine Drive, Mumbai', 'Headphones', '2025-10-05', 1);


select * from buyer as br
inner join shopping as sh
on br.cart_id = sh.cart_id

select * from buyer as br
right join shopping as sh
on br.cart_id = sh.cart_id


select * from buyer as br
left join shopping as sh
on br.cart_id = sh.cart_id


select * from buyer as br
full join shopping as sh
on br.cart_id = sh.cart_id




