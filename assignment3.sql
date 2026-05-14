create table Student
(
    Rn integer primary key,
    Name varchar(20),
    Address varchar(50),
    Marks integer,
    DOB date,
    Batch_Code varchar(10)
);

create table Batch
(
    Batch_Code varchar(10) primary key,
    Name varchar(20),
    Duration varchar(20),
    Description varchar(50),
    Trainer_ID integer
);

create table Fees
(
    Rn integer,
    Fees_Paid integer,
    Date_Paid date
);
create table Trainer
(
    Trainer_ID integer primary key,
    Trainer_Name varchar(30),
    Address varchar(50),
    Qualification varchar(30),
    Experience integer,
    Domain varchar(30)
);
insert into Trainer
values
(101,'Ravi','Chennai','MCA',5,'Java'),
(102,'Priya','Coimbatore','MSc',4,'Python');

insert into Batch
values
('B101','Java','6 Months','Java Full Stack',101),
('B102','Python','4 Months','Python Full Stack',102);

insert into Student
values
(1,'Arun','Salem',450,'2004-05-12','B101'),
(2,'Kavi','Erode',470,'2003-09-20','B102');

insert into Fees
values
(1,25000,'2026-01-10'),
(2,30000,'2026-01-15');

-- q1
select Student.Name,
Student.Address,
Batch.Batch_Code,
Batch.Name as Batch_Name,
Trainer.Trainer_Name,
Batch.Duration

from Student
join Batch
on Student.Batch_Code=Batch.Batch_Code
join Trainer
on Batch.Trainer_ID=Trainer.Trainer_ID;

-- q2
select Student.Name,
Fees.Fees_Paid,
Fees.Date_Paid
from Student
join Fees
on Student.Rn = Fees.Rn;

-- q3
select Batch.Batch_Code,
Batch.Name as Batch_Name,
Trainer.*
from Batch 
join Trainer
on Batch.Trainer_ID=Trainer.Trainer_ID;