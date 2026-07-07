mysql> create database demo1;
Query OK, 1 row affected (0.04 sec)

mysql> use demo;
Database changed
mysql> create table Student(stud_id int(5) primary key not null,FirstName varchar(20) not null,LastName varchar(20) not null,Age int not null,PhoneNo varchar(10) not null,Address varchar(50) not null);
Query OK, 0 rows affected, 1 warning (0.08 sec)

mysql> desc Student;
+-----------+-------------+------+-----+---------+-------+
| Field     | Type        | Null | Key | Default | Extra |
+-----------+-------------+------+-----+---------+-------+
| stud_id   | int         | NO   | PRI | NULL    |       |
| FirstName | varchar(20) | NO   |     | NULL    |       |
| LastName  | varchar(20) | NO   |     | NULL    |       |
| Age       | int         | NO   |     | NULL    |       |
| PhoneNo   | varchar(10) | NO   |     | NULL    |       |
| Address   | varchar(50) | NO   |     | NULL    |       |
+-----------+-------------+------+-----+---------+-------+
6 rows in set (0.00 sec)

mysql> insert into Student values(101,'Himanshi','Rewatkar',20,'9137046126','Powai');
Query OK, 1 row affected (0.02 sec)

mysql> insert into Student values(102,'Fatima','Shaikh',20,'7124578369','Bandup');
Query OK, 1 row affected (0.01 sec)

mysql> insert into Student values(103,'Pooja ','Maurya',20,'9145682376','Powai');
Query OK, 1 row affected (0.01 sec)

mysql> insert into Student values(104,'Geetika ','Jharwal',20,'7894561239','Noida');
Query OK, 1 row affected (0.01 sec)

mysql> insert into Student values(105,'Omkar ','Kamble',20,'9137468253','Vikroli');
Query OK, 1 row affected (0.01 sec)

mysql> select * from Student;
+---------+-----------+----------+-----+------------+---------+
| stud_id | FirstName | LastName | Age | PhoneNo    | Address |
+---------+-----------+----------+-----+------------+---------+
|     101 | Himanshi  | Rewatkar |  20 | 9137046126 | Powai   |
|     102 | Fatima    | Shaikh   |  20 | 7124578369 | Bandup  |
|     103 | Pooja     | Maurya   |  20 | 9145682376 | Powai   |
|     104 | Geetika   | Jharwal  |  20 | 7894561239 | Noida   |
|     105 | Omkar     | Kamble   |  20 | 9137468253 | Vikroli |
+---------+-----------+----------+-----+------------+---------+
5 rows in set (0.00 sec)

mysql> select * from Student order by LastName;
+---------+-----------+----------+-----+------------+---------+
| stud_id | FirstName | LastName | Age | PhoneNo    | Address |
+---------+-----------+----------+-----+------------+---------+
|     104 | Geetika   | Jharwal  |  20 | 7894561239 | Noida   |
|     105 | Omkar     | Kamble   |  20 | 9137468253 | Vikroli |
|     103 | Pooja     | Maurya   |  20 | 9145682376 | Powai   |
|     101 | Himanshi  | Rewatkar |  20 | 9137046126 | Powai   |
|     102 | Fatima    | Shaikh   |  20 | 7124578369 | Bandup  |
+---------+-----------+----------+-----+------------+---------+
5 rows in set (0.01 sec)
