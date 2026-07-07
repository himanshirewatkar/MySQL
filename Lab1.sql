mysql> create database StudentManagementSystem;
Query OK, 1 row affected (0.03 sec)

mysql> use StudentManagementSystem;
Database changed
mysql> create table Student(student_id varchar(10)not null primary key,First_Name varchar(20) not null,Last_Name varchar(10) not null,DateOfBirth DateTime not null,Gender varchar(10) not null, Email varchar(30)not null,Phone varchar(10) not null);
Query OK, 0 rows affected (0.07 sec)

mysql> desc Student;
+-------------+-------------+------+-----+---------+-------+
| Field       | Type        | Null | Key | Default | Extra |
+-------------+-------------+------+-----+---------+-------+
| student_id  | varchar(10) | NO   | PRI | NULL    |       |
| First_Name  | varchar(20) | NO   |     | NULL    |       |
| Last_Name   | varchar(10) | NO   |     | NULL    |       |
| DateOfBirth | datetime    | NO   |     | NULL    |       |
| Gender      | varchar(10) | NO   |     | NULL    |       |
| Email       | varchar(30) | NO   |     | NULL    |       |
| Phone       | varchar(10) | NO   |     | NULL    |       |
+-------------+-------------+------+-----+---------+-------+
7 rows in set (0.00 sec)

mysql> insert into Student values('S101','Himanshi','Rewatkar','2005-08-05','Female','himanshirewatkar@gmail.com','9137046126');
Query OK, 1 row affected (0.01 sec)

mysql> insert into Student values('S102','Fatima','Shaikh','2005-10-26','Female','fatimaShaikh@gmail.com','9874561235');
Query OK, 1 row affected (0.01 sec)

mysql> insert into Student values('S103','Pooja','Maurya','2005-10-05','Female','poojamaurya@gmail.com','7894561234');
Query OK, 1 row affected (0.01 sec)

mysql> insert into Student values('S104','Geetika','Jharwal','2005-09-13','Female','geetika@gmail.com','9137465824');
Query OK, 1 row affected (0.00 sec)

mysql> insert into Student values('S105','Shivi','Kumari','2005-07-13','Female','shivi@gmail.com','7845129639');
Query OK, 1 row affected (0.01 sec)

mysql> Select *from Student;
+------------+------------+-----------+---------------------+--------+----------------------------+------------+
| student_id | First_Name | Last_Name | DateOfBirth         | Gender | Email                      | Phone      |
+------------+------------+-----------+---------------------+--------+----------------------------+------------+
| S101       | Himanshi   | Rewatkar  | 2005-08-05 00:00:00 | Female | himanshirewatkar@gmail.com | 9137046126 |
| S102       | Fatima     | Shaikh    | 2005-10-26 00:00:00 | Female | fatimaShaikh@gmail.com     | 9874561235 |
| S103       | Pooja      | Maurya    | 2005-10-05 00:00:00 | Female | poojamaurya@gmail.com      | 7894561234 |
| S104       | Geetika    | Jharwal   | 2005-09-13 00:00:00 | Female | geetika@gmail.com          | 9137465824 |
| S105       | Shivi      | Kumari    | 2005-07-13 00:00:00 | Female | shivi@gmail.com            | 7845129639 |
+------------+------------+-----------+---------------------+--------+----------------------------+------------+
5 rows in set (0.00 sec)

