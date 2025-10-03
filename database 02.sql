create table bank(
bank_id serial primary key,
bank_name varchar,
branch varchar
)


create table account_holder(
client_name varchar primary key,
account_no int,
email varchar,
opening_date date,
bank_id int,

FOREIGN key( bank_id) REFERENCES bank(bank_id)

)


insert into bank( bank_id, bank_name, branch) values
(1, 'State Bank of India', 'Mumbai Main Branch'),
(2, 'HDFC Bank', 'Bangalore MG Road'),
(3, 'ICICI Bank', 'Delhi Connaught Place'),
(4, 'Axis Bank', 'Pune Shivaji Nagar'),
(5, 'Kotak Mahindra Bank', 'Chennai T Nagar');


insert into account_holder( client_name, account_no, email, opening_date, bank_id) values
('Rahul Sharma', 1001, 'rahul.sharma@example.com', '2023-05-10', 1),
('Priya Singh', 1002, 'priya.singh@example.com', '2023-06-15', 2),
('Ankit Verma', 1003, 'ankit.verma@example.com', '2023-07-20', 3),
('Neha Gupta', 1004, 'neha.gupta@example.com', '2023-08-05', 1),
('Vikram Joshi', 1005, 'vikram.joshi@example.com', '2023-09-12', 4);

select * from bank as b
inner join account_holder as acc
on b.bank_id = acc.bank_id

select * from bank as b
left join account_holder as acc
on b.bank_id = acc.bank_id

select * from bank as b
right join account_holder as acc
on b.bank_id = acc.bank_id

select * from bank as b
full join account_holder as acc
on b.bank_id = acc.bank_id

