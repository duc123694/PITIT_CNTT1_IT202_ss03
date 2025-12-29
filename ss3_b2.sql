create database QuanLySinhVien;
use QuanLySinhVien;
create table Student (
	student_id varchar(10) primary key,
    full_name varchar(50) not null,
    date_of_birth date not null,
    email varchar(50) not null unique
);
insert into Student(student_id, full_name, date_of_birth,email)
values ('1','duc','2006-05-04','tienducle@gmail.com'),
('2','nam','2006-12-4','namle@gmail.com'),
('3','hoang','2006-3-3','hoangduc@gamil.com');
update Student
set email = 'duchoang@gmail.com'
where student_id = '3';
update Student
set date_of_birth = '2005-5-5'
where student_id = '2';
delete from Student where student_id='1';
select * from Student;