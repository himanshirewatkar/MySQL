mysql> create database Demo;
Query OK, 1 row affected (0.02 sec)

mysql> use Demo;
Database changed
mysql> create table Employee(emp_id varchar(10) not null primary key,first_name varchar(20) not null,last_name varchar(20) not null, age int(10) not null,email varchar(50) not null);
Query OK, 0 rows affected, 1 warning (0.03 sec)

mysql> desc Employee;
+------------+-------------+------+-----+---------+-------+
| Field      | Type        | Null | Key | Default | Extra |
+------------+-------------+------+-----+---------+-------+
| emp_id     | varchar(10) | NO   | PRI | NULL    |       |
| first_name | varchar(20) | NO   |     | NULL    |       |
| last_name  | varchar(20) | NO   |     | NULL    |       |
| age        | int         | NO   |     | NULL    |       |
| email      | varchar(50) | NO   |     | NULL    |       |
+------------+-------------+------+-----+---------+-------+
5 rows in set (0.00 sec)

mysql> insert into Employee values('E101','Himanshi','Rewatkar',20,'himanshi@gmail.com');
Query OK, 1 row affected (0.01 sec)

mysql> insert into Employee values('E102','Prakash','Rewatkar',50,'prakash@gmail.com');
Query OK, 1 row affected (0.01 sec)

mysql> insert into Employee values('E103','Ramesh','Kumar',55,'ramesh@gmail.com');
Query OK, 1 row affected (0.01 sec)

mysql> insert into Employee values('E104','Fatima','Shaikh',20,'fatima@gmail.com');
Query OK, 1 row affected (0.01 sec)

mysql> insert into Employee values('E105','Pooja','Maurya',20,'pooja@gmail.com');
Query OK, 1 row affected (0.01 sec)

mysql> select * from Employee;
+--------+------------+-----------+-----+--------------------+
| emp_id | first_name | last_name | age | email              |
+--------+------------+-----------+-----+--------------------+
| E101   | Himanshi   | Rewatkar  |  20 | himanshi@gmail.com |
| E102   | Prakash    | Rewatkar  |  50 | prakash@gmail.com  |
| E103   | Ramesh     | Kumar     |  55 | ramesh@gmail.com   |
| E104   | Fatima     | Shaikh    |  20 | fatima@gmail.com   |
| E105   | Pooja      | Maurya    |  20 | pooja@gmail.com    |
+--------+------------+-----------+-----+--------------------+
5 rows in set (0.00 sec)

mysql> select first_name,last_name from Employee;
+------------+-----------+
| first_name | last_name |
+------------+-----------+
| Himanshi   | Rewatkar  |
| Prakash    | Rewatkar  |
| Ramesh     | Kumar     |
| Fatima     | Shaikh    |
| Pooja      | Maurya    |
+------------+-----------+
5 rows in set (0.00 sec)

mysql> select first_name,last_name,age from Employee where age > 30;
+------------+-----------+-----+
| first_name | last_name | age |
+------------+-----------+-----+
| Prakash    | Rewatkar  |  50 |
| Ramesh     | Kumar     |  55 |
+------------+-----------+-----+
2 rows in set (0.00 sec)

mysql> UPDATE Employee SET age = age + 1 WHERE age > 25;
Query OK, 2 rows affected (0.01 sec)
Rows matched: 2  Changed: 2  Warnings: 0

mysql> select * from Employee;
+--------+------------+-----------+-----+--------------------+
| emp_id | first_name | last_name | age | email              |
+--------+------------+-----------+-----+--------------------+
| E101   | Himanshi   | Rewatkar  |  20 | himanshi@gmail.com |
| E102   | Prakash    | Rewatkar  |  51 | prakash@gmail.com  |
| E103   | Ramesh     | Kumar     |  56 | ramesh@gmail.com   |
| E104   | Fatima     | Shaikh    |  20 | fatima@gmail.com   |
| E105   | Pooja      | Maurya    |  20 | pooja@gmail.com    |
+--------+------------+-----------+-----+--------------------+
5 rows in set (0.00 sec)