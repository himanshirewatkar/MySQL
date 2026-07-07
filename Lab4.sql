mysql> create database Studentmanagementsystem1;
Query OK, 1 row affected (0.03 sec)

mysql> use Studentmanagementsystem1;
Database changed
mysql> create table Student ( StudentId int primary key not null,FirstName varchar(20) not null,lastName varchar(20) not null);
Query OK, 0 rows affected (0.09 sec)

mysql> desc Student;
+-----------+-------------+------+-----+---------+-------+
| Field     | Type        | Null | Key | Default | Extra |
+-----------+-------------+------+-----+---------+-------+
| StudentId | int         | NO   | PRI | NULL    |       |
| FirstName | varchar(20) | NO   |     | NULL    |       |
| lastName  | varchar(20) | NO   |     | NULL    |       |
+-----------+-------------+------+-----+---------+-------+
3 rows in set (0.05 sec)

mysql> insert into Student values(101,'Himanshi','Rewatkar');
Query OK, 1 row affected (0.02 sec)

mysql> insert into Student values(102,'Fatima','Shaikh');
Query OK, 1 row affected (0.01 sec)

mysql> insert into Student values(103,'Pooja','Maurya');
Query OK, 1 row affected (0.01 sec)

mysql> insert into Student values(104,'Geetika','Jharwal');
Query OK, 1 row affected (0.01 sec)

mysql> insert into Student values(105,'Omkar','Kamble');
Query OK, 1 row affected (0.01 sec)

mysql> select * from Student;
+-----------+-----------+----------+
| StudentId | FirstName | lastName |
+-----------+-----------+----------+
|       101 | Himanshi  | Rewatkar |
|       102 | Fatima    | Shaikh   |
|       103 | Pooja     | Maurya   |
|       104 | Geetika   | Jharwal  |
|       105 | Omkar     | Kamble   |
+-----------+-----------+----------+
5 rows in set (0.01 sec)

mysql> create table Course(CourseId int primary key not null,CourseName varchar(20) not null);
Query OK, 0 rows affected (0.04 sec)

mysql> desc Course;
+------------+-------------+------+-----+---------+-------+
| Field      | Type        | Null | Key | Default | Extra |
+------------+-------------+------+-----+---------+-------+
| CourseId   | int         | NO   | PRI | NULL    |       |
| CourseName | varchar(20) | NO   |     | NULL    |       |
+------------+-------------+------+-----+---------+-------+
2 rows in set (0.02 sec)

mysql> insert into Course values(1,'MySQL');
Query OK, 1 row affected (0.01 sec)

mysql> insert into Course values(2,'Python');
Query OK, 1 row affected (0.01 sec)

mysql> insert into Course values(3,'Java');
Query OK, 1 row affected (0.01 sec)

mysql> insert into Course values(4,'Biology');
Query OK, 1 row affected (0.01 sec)

mysql> insert into Course values(5,'SQA');
Query OK, 1 row affected (0.01 sec)

mysql> select * from Course;
+----------+------------+
| CourseId | CourseName |
+----------+------------+
|        1 | MySQL      |
|        2 | Python     |
|        3 | Java       |
|        4 | Biology    |
|        5 | SQA        |
+----------+------------+
5 rows in set (0.00 sec)

mysql> create table Enrollment(EnrollmentID int primary key not null,StudentID int not null,CourseID int not null,foreign key (StudentID) references Student(StudentID),foreign key (CourseID) references Course(CourseID));
Query OK, 0 rows affected (0.05 sec)

mysql> desc Enrollment;
+--------------+------+------+-----+---------+-------+
| Field        | Type | Null | Key | Default | Extra |
+--------------+------+------+-----+---------+-------+
| EnrollmentID | int  | NO   | PRI | NULL    |       |
| StudentID    | int  | NO   | MUL | NULL    |       |
| CourseID     | int  | NO   | MUL | NULL    |       |
+--------------+------+------+-----+---------+-------+
3 rows in set (0.01 sec)

mysql> select * from Student;
+-----------+-----------+----------+
| StudentId | FirstName | lastName |
+-----------+-----------+----------+
|       101 | Himanshi  | Rewatkar |
|       102 | Fatima    | Shaikh   |
|       103 | Pooja     | Maurya   |
|       104 | Geetika   | Jharwal  |
|       105 | Omkar     | Kamble   |
+-----------+-----------+----------+
5 rows in set (0.00 sec)

mysql> select * from Course;
+----------+------------+
| CourseId | CourseName |
+----------+------------+
|        1 | MySQL      |
|        2 | Python     |
|        3 | Java       |
|        4 | Biology    |
|        5 | SQA        |
+----------+------------+
5 rows in set (0.00 sec)

mysql> insert into Enrollment values(1,101,1);
Query OK, 1 row affected (0.02 sec)

mysql> insert into Enrollment values(2,102,2);
Query OK, 1 row affected (0.01 sec)

mysql> insert into Enrollment values(3,103,3);
Query OK, 1 row affected (0.01 sec)

mysql> insert into Enrollment values(4,104,4);
Query OK, 1 row affected (0.01 sec)

mysql> insert into Enrollment values(5,105,5);
Query OK, 1 row affected (0.01 sec)

mysql> select * from Enrollment;
+--------------+-----------+----------+
| EnrollmentID | StudentID | CourseID |
+--------------+-----------+----------+
|            1 |       101 |        1 |
|            2 |       102 |        2 |
|            3 |       103 |        3 |
|            4 |       104 |        4 |
|            5 |       105 |        5 |
+--------------+-----------+----------+
5 rows in set (0.00 sec)

mysql> select StudentID,FirstName,lastName from Student inner join Course onStudent.CourseID=Course.CourseId;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near '.CourseID=Course.CourseId' at line 1
mysql> select s.StudentID, s.FirstName, s.LastName, c.CourseName from Student s inner join Enrollment e on s.StudentID=e.StudentID inner join Course c on e.CourseID = c.CourseID;
+-----------+-----------+----------+------------+
| StudentID | FirstName | LastName | CourseName |
+-----------+-----------+----------+------------+
|       101 | Himanshi  | Rewatkar | MySQL      |
|       102 | Fatima    | Shaikh   | Python     |
|       103 | Pooja     | Maurya   | Java       |
|       104 | Geetika   | Jharwal  | Biology    |
|       105 | Omkar     | Kamble   | SQA        |
+-----------+-----------+----------+------------+
5 rows in set (0.00 sec)
