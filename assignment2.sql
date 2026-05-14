create table Employee
(
    Employee_ID integer auto_increment primary key,
    Name varchar(20) not null,
    Exp integer check(Exp >=2),
    Salary integer check(Salary between 12000 and 30000),
    Department_Name varchar(20)
    check(Department_Name in ('HR','Sales','Accts','IT')),
    Manager_Name varchar(20)
);

insert into Employee(Name,Exp,Salary,Department_Name,Manager_Name)
values
('Aman',3,20000,'HR','Ravi'),
('Kavi',5,25000,'Sales','Priya'),
('Arun',4,18000,'IT','Ravi'),
('Neha',6,27000,'Accts','Kumar'),
('Anu',2,15000,'HR','Ravi');

-- q1
select Employee_ID,
Name,
Salary
from Employee;

-- q2
select Employee_ID as 'Employee ID',
Name as 'Name of Employee',
Salary as 'Salary of Employee'
from Employee;

-- q3
select Name,
Salary,
Salary + 2000 as Incremented_Salary
from Employee;

-- q4
select Department_Name,
sum(Salary) as Total_Salary
from Employee
group by Department_Name;

-- q5
select Department_Name,
sum(Salary) as Total_Salary,
max(Salary) as Maximum_Salary,
avg(Salary) as Average_Salary
from Employee
group by Department_Name;

-- q6
select *
from Employee
order by Salary asc;

-- q7
select Employee_ID,
Name,
Salary
from Employee;

-- q8
select rank() over(order by Salary desc) as Ranking,
Name,
Salary
from Employee;

-- q9
alter table Employee
add Age integer;

-- q10
alter table Employee
alter Age set default 26;

-- q11
alter table Employee
add constraint chk_age
check(Age between 26 and 60);

update Employee
set Age=26
where Age is null;

-- q12
select count(distinct Department_Name) as Total_Departments
from Employee;

-- q13
select upper(Name)
from Employee;

-- q14
select substring(Name,1,4)
from Employee;

-- q15
drop table Employee;
select Name,
instr(Name,'a')
from Employee;

-- q16
select Department_Name,
count(*) as Total_Employees
from Employee
group by Department_Name;

-- q17
select Manager_Name,
count(*) as Total_Employees
from Employee
group by Manager_Name;

-- q18
select *
from Employee
where Employee_ID in (101,102,110);

-- q19
select *
from Employee
where Employee_ID between 100 and 101;

-- q20
select *
from Employee
where Department_Name='HR';

-- q21
select *
from Employee
where Department_Name in ('HR','Accts');

-- q22
select *
from Employee
where Name like 'A%';

-- q23
select *
from Employee
where Name like '%a%';

-- q24
select Department_Name,
avg(Salary) as Average_Salary
from Employee
group by Department_Name
having avg(Salary) < 12000;

-- q25
select *
from Employee
where Department_Name!='Accts'
and Salary not between 10000 and 20000;