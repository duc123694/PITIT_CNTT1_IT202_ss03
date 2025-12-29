create database cntt1_ss3_b5;
use cntt1_ss3_b5;
create table Score (
	student_id varchar(10) not null,
    subject_id varchar(10) not null,
	mid_score decimal(4,2) not null check (mid_score between 0 and 10),
    final_score decimal(4,2) not null check (final_score between 0 and 10),
    primary key (student_id,subject_id)
);
insert into Score (student_id, subject_id, mid_score, final_score)
values 
('1', 'MH01', 7.5, 8),
('2', 'MH01', 6, 9);
update Score set final_score = '7' where student_id = '1';
select * from Score;
select * from Score where final_score >= 8;