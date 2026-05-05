drop database if exists ss7_bt4;
create database ss7_bt4;
use ss7_bt4;


create table Courses (
    id int auto_increment primary key,
    title varchar(255)
);

create table Enrollments (
    id int auto_increment primary key,
    course_id int null
);

insert into Courses (title) values
('SQL Basic'),
('Java Core'),
('Python'),
('Web Dev'),
('Data Analysis');

insert into Enrollments (course_id) values
(1),
(2),
(NULL);

-- lỗi 
select *from Courses where id not in (select course_id from Enrollments);

-- sửa lại thêm subquery 
select *from Courses where id not in (select course_id from Enrollments where course_id is not null );

-- dùng exist chuânr nhất 
select * 
from Courses c
where not exists (
    select 1 
    from Enrollments e
    where e.course_id = c.id
);