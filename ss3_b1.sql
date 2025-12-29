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
('2','nam','2006-12-4','namle@gmail.com');
select * from Student;