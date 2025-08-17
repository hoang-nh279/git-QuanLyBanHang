create database QuanLySinhVien;
use QuanLySinhVien;

create table class(
classID int not null AUTO_increment primary key,
 classname varchar(60) NOT NULL,
 StartDate datetime not null,
 status BIT
 
);
create table Student(
studentID int not null auto_increment primary key,
studentName varchar(50) not null,
Address varchar(50) ,
Phone varchar(20),
status BIT,
classId int not null,
foreign key (classId) references class (classID) 
);
create table Subject(
subID int not null auto_increment primary key,
subName varchar(50) not null,
Credit TINYINT not null default 1 check (Credit >= 1),
Status BIT default 1
);
CREATE TABLE Mark(
MarkId INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
SubId INT NOT NULL,
StudentId INT NOT NULL,
Mark FLOAT DEFAULT 0 CHECK ( Mark BETWEEN 0 AND 100),
ExamTimes TINYINT DEFAULT 1,
UNIQUE (SubId, StudentId),
FOREIGN KEY (SubId) REFERENCES Subject (SubId),
FOREIGN KEY (StudentId) REFERENCES Student (StudentId)
);