create database lms_d;
use lms_d;

create table students (
    student_id int primary key,
    first_name varchar(50),
    last_name varchar(50),
    email varchar(100),
    registration_date date,
    country varchar(50)
);

create table instructors (
    instructor_id int primary key,
    instructor_name varchar(100),
    specialization varchar(100),
    joining_date date
);

create table courses (
    course_id int primary key,
    course_name varchar(100),
    category varchar(50),
    course_fee decimal(10,2),
    instructor_id int,
    foreign key (instructor_id) references instructors(instructor_id)
);

create table enrollments (
    enrollment_id int primary key,
    student_id int,
    course_id int,
    enrollment_date date,
    completion_status varchar(20),
    foreign key (student_id) references students(student_id),
    foreign key (course_id) references courses(course_id)
);

create table assignments (
    assignment_id int primary key,
    course_id int,
    assignment_title varchar(100),
    max_marks int,
    due_date date,
    foreign key (course_id) references courses(course_id)
);

create table assignment_submissions (
    submission_id int primary key,
    assignment_id int,
    student_id int,
    marks_obtained int,
    submission_date date,
    foreign key (assignment_id) references assignments(assignment_id),
    foreign key (student_id) references students(student_id)
);

create table payments (
    payment_id int primary key,
    student_id int,
    amount_paid decimal(10,2),
    payment_date date,
    payment_method varchar(20),
    foreign key (student_id) references students(student_id)
);

insert into students values
(1,'prateek','satyal','prateek@gmail.com','2025-01-10','nepal'),
(2,'aayusha','pandey','aayusha@gmail.com','2025-01-15','nepal');

insert into instructors values
(1,'ram sharma','java','2023-01-10');

insert into courses values
(1,'java programming','programming',500,1);

insert into enrollments values
(1,1,1,'2025-04-01','completed');

insert into assignments values
(1,1,'java basics',100,'2025-05-01');

insert into assignment_submissions values
(1,1,1,85,'2025-04-25');

insert into payments values
(1,1,500,'2025-04-01','card');

-- q1. students who paid more than average payment
select * 
from students
where student_id in (
    select student_id
    from payments
    where amount_paid > (
        select avg(amount_paid) from payments
    )
);

-- q2. courses with fee greater than average fee
select *
from courses
where course_fee > (
    select avg(course_fee)
    from courses
);

-- q3. instructor teaching the most expensive course
select *
from instructors
where instructor_id = (
    select instructor_id
    from courses
    where course_fee = (
        select max(course_fee)
        from courses
    )
);

-- q4. students enrolled in highest fee course
select *
from students
where student_id in (
    select student_id
    from enrollments
    where course_id = (
        select course_id
        from courses
        where course_fee = (
            select max(course_fee)
            from courses
        )
    )
);

-- q5. assignments with max marks above average
select *
from assignments
where max_marks > (
    select avg(max_marks)
    from assignments
);

-- q6. students who submitted at least one assignment
select *
from students
where student_id in (
    select student_id
    from assignment_submissions
);

-- q7. students who never submitted assignment
select *
from students
where student_id not in (
    select student_id
    from assignment_submissions
);

-- q8. courses that have enrollments
select *
from courses
where course_id in (
    select course_id
    from enrollments
);

-- q9. courses with no enrollments
select *
from courses
where course_id not in (
    select course_id
    from enrollments
);

-- q10. instructors not assigned to any course
select *
from instructors
where instructor_id not in (
    select instructor_id
    from courses
);

-- q11. students whose total payment is higher than average payment of all students
select s.*
from students s
where (
    select sum(amount_paid)
    from payments p
    where p.student_id = s.student_id
) >
(
    select avg(total_payment)
    from (
        select sum(amount_paid) as total_payment
        from payments
        group by student_id
    ) t
);