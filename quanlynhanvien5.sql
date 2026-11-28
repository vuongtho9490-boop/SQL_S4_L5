create database QuanLyNhanVien5;
use QuanLyNhanVien5;
create table employees(
emp_id varchar(10) primary key,
full_name varchar (100) not null,
birth_year int,
department varchar (50) not null,
salary int,
phone varchar(15)null
);

insert into employees(emp_id,full_name,birth_year,department,salary,phone)
values
('001','Nguyen thi Hanh','1992','HR',4000000,'0901525867'),
('002','Truong thi Thanh','1998','HR',10000000,'0901525297'),
('003','Nguyen van Nam','1995','IT',15000000,'0916325867'),
('004','Bui van Phong','1995','HR',8000000,'0901559867'),
('005','Dang thi Thuc Anh','1999','IT',19000000,null),
('006','Trinh thu Trang','1997','IT',20000000,'0903368867'),
('007','Ngo tri Cuong','1990','IT',16000000,null),
('008','Le thi Thuong','1991','IT',30000000,'09033925867'),
('009','Nguyen Tuan Anh','1992','HR',10000000,'0901525214'),
('010','Vuong thi Nguyet','1998','HR',5000000,null);

select*from employees where salary between 10000000 and 20000000;
select*from employees where department in ('HR','IT');
select*from employees where full_name like '%anh%';
select*from employees where phone is null;
SET SQL_SAFE_UPDATES = 0;
update employees set salary = salary * 1.1 where department = 'IT';
update employees set phone ='0987158963' where emp_id='005';
update employees set phone ='0972106088' where emp_id='007';
update employees set phone ='0982184059' where emp_id='010';

delete from employees where salary < 5000000;


