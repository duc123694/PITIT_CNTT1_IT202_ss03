create database cnnt1_ss3_b4;
use cnnt1_ss3_b4;
create table Student (
	student_id varchar(10) primary key,
    full_name varchar(50) not null,
    date_of_birth date not null,
    email varchar(50) not null unique
);
create table Subjects (
	subjects_id varchar(10) primary key,
    subjects_name varchar(50) not null,
    credit int not null check (credit>0)
);
create table Enrollment (
	student_id varchar (10) not null,
    subjects_id varchar(10) not null,
    enroll_date date not null,
    constraint fk_student 
    foreign key (student_id)
    references Student(student_id),
    constraint fk_subjects
    foreign key (subjects_id)
    references Subjects(subjects_id)
);
INSERT IGNORE INTO Student VALUES
(1, 'Nguyễn Văn An', '2002-05-10', 'an@gmail.com'),
(2, 'Trần Thị Bình', '2001-11-20', 'binh@gmail.com'),
(3, 'Lê Hoàng Cường', '2003-03-15', 'cuong@gmail.com'),
(10, 'Phạm Minh Đức', '2003-08-12', 'duc.pham@gmail.com');
INSERT IGNORE INTO Subject VALUES
(1, 'Cơ sở dữ liệu', 3),
(2, 'Lập trình C', 4),
(3, 'Cấu trúc dữ liệu', 3);
INSERT IGNORE INTO Enrollment VALUES
(1, 1, '2024-09-01'),
(1, 2, '2024-09-01'),
(2, 1, '2024-09-02'),
(2, 3, '2024-09-02'),
(10, 1, '2024-09-05'),
(10, 2, '2024-09-05');