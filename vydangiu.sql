create database quanlysinhvien;
use quanlysinhvien;
create table if not exists student (
student_id int primary key,
full_name varchar (100) not null unique,
date_of_birth date not null,
sex bit default b'1',  --  0 là nữ,1 là nam,
Phone varchar (11) not null unique,
Address varchar (150) not null,
Point int not null check(point>=0) default 100
);


INSERT INTO student (student_id, full_name, date_of_birth, sex, phone, address, point)
VALUES
(1, 'Nguyen Van A', '2003-01-15', 'M', '0901123456', 'Ha Noi', 8.2),
(2, 'Tran Thi B', '2004-03-22', 'F', '0912234567', 'Ho Chi Minh', 7.5),
(3, 'Le Van C', '2003-07-09', 'M', '0923345678', 'Da Nang', 6.8),
(4, 'Pham Thi D', '2004-11-30', 'F', '0934456789', 'Hai Phong', 9.1),
(5, 'Hoang Van E', '2002-12-01', 'M', '0945567890', 'Can Tho', 5.9),
(6, 'Vu Thi F', '2003-05-17', 'F', '0956678901', 'Hue', 7.9),
(7, 'Dang Van G', '2004-08-25', 'M', '0967789012', 'Thanh Hoa', 8.7),
(8, 'Do Thi H', '2003-10-05', 'F', '0978890123', 'Nha Trang', 6.4),
(9, 'Bui Van I', '2002-04-14', 'M', '0989901234', 'Binh Duong', 7.2),
(10, 'Ngo Thi K', '2004-02-08', 'F', '0990012345', 'Vinh', 9.0);
update Student
Set point=60
where Sex = b'1' ;
delete From student
where point(30);
SELECT student_id, full_name, sex, point
From student
where point >= 80;


