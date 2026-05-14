create table Worker
(
    WORKER_ID integer primary key,
    FIRST_NAME varchar(20) not null,
    LAST_NAME varchar(20),
    SALARY integer check(SALARY between 10000 and 25000),
    JOINING_DATE datetime,
    DEPARTMENT varchar(20)check(DEPARTMENT in ('HR','Sales','Accts','IT'))
);
insert into Worker
values
(1,'Vipul','Sharma',20000,'2016-06-11 00:00:00','HR'),
(2,'Satish','Kumar',15000,'2014-02-20 00:00:00','Sales'),
(3,'Amitabh','Singh',22000,'2014-02-15 00:00:00','IT'),
(4,'Neha','Rani',18000,'2015-09-10 00:00:00','Accts');

-- q1
select FIRST_NAME as WORKER_NAME
from Worker;
-- q2 
select upper(FIRST_NAME)
from Worker;
-- q3
select distinct DEPARTMENT
from Worker;
-- q4
select substring(FIRST_NAME,1,3)
from Worker;
-- q5
select instr(FIRST_NAME,'a')
from Worker
where FIRST_NAME='Amitabh';
-- q6 
select rtrim(FIRST_NAME)
from Worker;
-- q7 
select ltrim(DEPARTMENT)
from Worker;
-- q8 
select distinct DEPARTMENT,length(DEPARTMENT)
from Worker;
-- q9
select replace(FIRST_NAME,'a','A')
from Worker;
-- q10
select concat(FIRST_NAME,' ',LAST_NAME) as COMPLETE_NAME
from Worker;
-- q11 
select *
from Worker
order by FIRST_NAME asc;
-- q12
select *
from Worker
order by FIRST_NAME asc,
DEPARTMENT desc;
-- q13
select *
from Worker
where FIRST_NAME in ('Vipul','Satish');
-- q14
select *
from Worker
where FIRST_NAME not in ('Vipul','Satish');
-- q15
select *
from Worker
where DEPARTMENT='Admin';
-- q16
select *
from Worker
where FIRST_NAME like '%a%';
-- q17
select *
from Worker
where FIRST_NAME like '%a';
-- q18
select *
from Worker
where FIRST_NAME like '%h'
and length(FIRST_NAME)=6;
-- q19
select *
from Worker
where SALARY between 100000 and 500000;
-- q20
select *
from Worker
where month(JOINING_DATE)=2
and year(JOINING_DATE)=2014;
-- q21
select count(*)
from Worker
where DEPARTMENT='Admin';