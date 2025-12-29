create database cntt1_ss3_b3;
use cntt1_ss3_b3;
create table Subjects (
	subjects_id varchar(10) primary key,
    subjects_name varchar(50) not null,
    credit int not null check (credit>0)
);
insert into Subjects(subjects_id,subjects_name,credit) values
('1','cơ sở dữ liệu','1'),
('2','lập trình C','400');
update Subjects set credit = '600' where subjects_id = '1';
update Subjects set subjects_name = 'cơ sở dữ liệu 1' where subjects_id = '1';
select * from Subjects;