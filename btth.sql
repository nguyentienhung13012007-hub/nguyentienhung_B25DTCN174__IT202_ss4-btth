
create database onl;
use onl;
create table Student(
    student_id int auto_increment primary key,
    student_name varchar(150) not null,
    email varchar(100) not null unique
);

create table Instructor(
    ins_id int auto_increment primary key,
    ins_name varchar(100) not null,
    ins_email varchar(100) not null unique
);

create table Course(
    course_id int auto_increment primary key,
    course_name varchar(150) not null,
    description_course text,
    total int not null check(total > 0),
    ins_id int,
    foreign key (ins_id) references Instructor(ins_id)
);

create table Enrollment(
    enrollment_id int auto_increment primary key,
    enrollment_date date not null,
    course_id int,
    student_id int,
    foreign key (course_id) references Course(course_id),
    foreign key (student_id) references Student(student_id),
    unique (course_id, student_id)
);

create table Result(
    result_id int auto_increment primary key,
    student_id int,
    course_id int,
    mid_score decimal(4,2) check (mid_score between 0 and 10),
    final_score decimal(4,2) check (final_score between 0 and 10),
    foreign key (student_id) references Student(student_id),
    foreign key (course_id) references Course(course_id),
    unique (student_id, course_id)
);

insert into Student (student_name, email) values
('Nguyen Van A', 'a@gmail.com'),
('Tran Thi B', 'b@gmail.com'),
('Le Van C', 'c@gmail.com'),
('Pham Thi D', 'd@gmail.com'),
('Hoang Van E', 'e@gmail.com');

insert into Instructor (ins_name, ins_email) values
('Teacher 1', 't1@gmail.com'),
('Teacher 2', 't2@gmail.com'),
('Teacher 3', 't3@gmail.com'),
('Teacher 4', 't4@gmail.com'),
('Teacher 5', 't5@gmail.com');

insert into Course (course_name, description_course, total, ins_id) values
('SQL', 'Hoc SQL co ban', 30, 1),
('Java', 'Lap trinh Java', 25, 2),
('Python', 'Lap trinh Python', 20, 3),
('HTML CSS', 'Thiet ke web', 15, 4),
('JavaScript', 'JS nang cao', 20, 5);

insert into Enrollment (enrollment_date, course_id, student_id) values
('2026-04-01', 1, 1),
('2026-04-02', 2, 1),
('2026-04-03', 1, 2),
('2026-04-04', 3, 3),
('2026-04-05', 4, 4);

insert into Result (student_id, course_id, mid_score, final_score) values
(1, 1, 7.5, 8.0),
(1, 2, 8.0, 9.0),
(2, 1, 6.0, 7.0),
(3, 3, 5.5, 6.5),
(4, 4, 9.0, 9.5);

update Student
set email = 'newemail@gmail.com'
where student_id = 1;

update Course
set description_course = 'Hoc SQL nang cao'
where course_id = 1;

update Result
set final_score = 9.5
where student_id = 1 and course_id = 1;

delete from Enrollment
where student_id = 4 and course_id = 4;

delete from Result
where student_id = 4 and course_id = 4;


select * from Student;

select * from Instructor;

select * from Course;

select * from Enrollment;

select * from Result;

