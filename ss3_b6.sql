create database qldt;
use qldt;
create table Student (
	student_id varchar(10) primary key,
    full_name varchar(50) not null,
    date_of_birth date,
    email varchar(50) unique
);
create table Subjects (
	subjects_id varchar(10) primary key,
    subjects_name varchar(50) not null,
    credit int not null check(credit > 0)
);
create table Enrollment (
	student_id int not null,
    subjects_id int not null,
    enroll_date date,
    primary key (student_id,subjects_id),
    constraint fk_enroll_student
    foreign key (student_id) references Student(student_id),
    constraint fk_enviroll_subjects
    foreign key (subjects_id) references Subjects(subjects_id)
);
create table Score (
	student_id int not null,
    subjects_id int not null,
    mid_score float check (mid_score between 0 and 10),
    final_score float check (final_score between 0 and 10),
    constraint fk_score_student 
    foreign key (student_id) references Student(student_id),
    constraint fk_score_subject
    foreign key (subjects_id) references Subjects(subjects_id)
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
INSERT IGNORE INTO Score VALUES
(1, 1, 7.5, 8.5),
(1, 2, 6.0, 7.0),
(2, 1, 8.0, 9.0),
(2, 3, 7.0, 8.0),
(10, 1, 7.0, 8.0),
(10, 2, 6.5, 7.5);
UPDATE Score
SET final_score = 8.2
WHERE student_id = 10
  AND subjects_id = 2;
DELETE FROM Enrollment
WHERE student_id = 10
  AND subjects_id = 2;

DELETE FROM Score
WHERE student_id = 10
  AND subjects_id = 2;
SELECT * FROM Student;
SELECT * FROM Subject;
SELECT * FROM Enrollment;
SELECT * FROM Score;
SELECT
    s.student_id,
    s.full_name,
    sub.subjects_name,
    sc.mid_score,
    sc.final_score
FROM Student s
JOIN Score sc ON s.student_id = sc.student_id
JOIN Subject sub ON sc.subjects_id = sub.subject_id
ORDER BY s.student_id;