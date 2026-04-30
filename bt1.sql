create database btth1;
use btth1;

create table  teachers (
    id int primary key auto_increment,
    full_name varchar(100) not null,
    salary decimal(10,2) not null
);

create table courses (
    id int primary key auto_increment,
    course_name varchar(100) not null,
    teacher_id int,
    credits int check (credits > 0),
    tuition_fee decimal(10,2),
    foreign key (teacher_id) references teachers(id)
);

create table students (
    id int primary key auto_increment,
    full_name varchar(100) not null,
    date_of_birth date,
    gender int not null check (gender in (0,1))
);

create table enrollments (
    id  int primary key auto_increment,
    student_id int,
    course_id int,
    date date,
    score decimal(4,2),
    foreign key (student_id) references students(id),
    foreign key (course_id) references courses(id)
);


insert into teachers (full_name, salary) values
('Nguyen Van A - IT', 1000),
('Tran Thi B - Marketing', 1200),
('Le Van C - IT', 1100);

insert into courses (course_name, teacher_id, credits, tuition_fee) values
('Lap trinh C', 1, 3, 300),
('Java Co Ban', 1, 4, 400),
('Marketing 101', 2, 3, 350),
('Tri tue nhan tao', 3, 4, 500),
('Co so du lieu', 3, 3, 450),
('Ky nang mem', null, 2, 200); 	

insert into students (full_name, date_of_birth, gender) values
('SV01', '2004-01-01', 'Male'),
('SV02', '2004-02-02', 'Female'),
('SV03', '2004-03-03', 'Male'),
('SV04', '2004-04-04', 'Female'),
('SV05', '2004-05-05', 'Male'),
('SV06', '2004-06-06', 'Female'),
('SV07', '2004-07-07', 'Male'),
('SV08', '2004-08-08', 'Female'),
('SV09', '2004-09-09', 'Male'),
('SV10', '2004-10-10', 'Female');


insert into enrollments (student_id, course_id, date, score) values
(1,1,'2025-01-01',8.5),
(2,1,'2025-01-02',7.0),
(3,2,'2025-01-03',9.0),
(4,2,'2025-01-04',null), 
(5,3,'2025-01-05',6.5),
(6,3,'2025-01-06',7.5),
(7,4,'2025-01-07',8.0),
(8,4,'2025-01-08',null), 
(9,5,'2025-01-09',9.5),
(10,5,'2025-01-10',8.0),
(1,2,'2025-01-11',7.5),
(2,3,'2025-01-12',6.0),
(3,4,'2025-01-13',8.5),
(4,5,'2025-01-14',7.0),
(5,6,'2025-01-15',8.0);

update teachers
set salary = salary * 1.10
where full_name like '%IT%';