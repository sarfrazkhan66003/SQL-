-- ZOMATO SQL PROJECT (Sample Academic Project)

CREATE DATABASE zomato_db;
USE zomato_db;

-- USERS TABLE
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    name VARCHAR(50),
    phone VARCHAR(15),
    address VARCHAR(100),
    location VARCHAR(50)
);

INSERT INTO users VALUES
(1,'Aman','900001','Indore Vijay Nagar','Indore'),
(2,'Rahul','900002','Bhopal MP Nagar','Bhopal'),
(3,'Neha','900003','Delhi Rohini','Delhi'),
(4,'Pooja','900004','Mumbai Andheri','Mumbai'),
(5,'Ravi','900005','Pune Wakad','Pune'),
(6,'Kunal','900006','Indore Palasia','Indore'),
(7,'Suresh','900007','Bhopal Arera','Bhopal'),
(8,'Ankit','900008','Delhi Dwarka','Delhi'),
(9,'Vikas','900009','Mumbai Borivali','Mumbai'),
(10,'Shubham','900010','Indore Rajwada','Indore'),
(11,'Aarti','900011','Pune Hinjewadi','Pune'),
(12,'Nikhil','900012','Delhi Laxmi Nagar','Delhi'),
(13,'Deepak','900013','Indore Bhawarkua','Indore'),
(14,'Kiran','900014','Bhopal Kolar','Bhopal'),
(15,'Rohit','900015','Mumbai Dadar','Mumbai'),
(16,'Sonal','900016','Pune Baner','Pune'),
(17,'Manoj','900017','Delhi Saket','Delhi'),
(18,'Priya','900018','Indore MIG','Indore'),
(19,'Ajay','900019','Bhopal TT Nagar','Bhopal'),
(20,'Isha','900020','Mumbai Kurla','Mumbai');

-- DELIVERY PARTNER TABLE
CREATE TABLE delivery_patner (
    patner_id INT PRIMARY KEY,
    name VARCHAR(50),
    phone VARCHAR(15),
    vehicle VARCHAR(20)
);

INSERT INTO delivery_patner VALUES
(1,'Ramesh','800001','Bike'),
(2,'Sanjay','800002','Bike'),
(3,'Mohit','800003','Scooter'),
(4,'Arjun','800004','Bike'),
(5,'Faizan','800005','Cycle'),
(6,'Vivek','800006','Bike'),
(7,'Anwar','800007','Scooter'),
(8,'Lokesh','800008','Bike'),
(9,'Sameer','800009','Bike'),
(10,'Yash','800010','Bike');

-- RESTAURANTS TABLE
CREATE TABLE restaurants (
    r_id INT PRIMARY KEY,
    r_name VARCHAR(50),
    location VARCHAR(50),
    rating FLOAT
);

INSERT INTO restaurants VALUES
(1,'Dominos','Indore',4.2),(2,'Pizza Hut','Bhopal',4.0),(3,'Burger King','Delhi',4.1),
(4,'McDonalds','Mumbai',4.3),(5,'Subway','Pune',4.0),(6,'KFC','Indore',4.1),
(7,'Haldiram','Delhi',4.4),(8,'Biryani House','Hyderabad',4.5),(9,'Cafe Coffee Day','Mumbai',3.9),
(10,'Barbeque Nation','Pune',4.6),(11,'Sagar Gaire','Bhopal',4.2),(12,'Apna Sweets','Indore',4.3),
(13,'Punjabi Dhaba','Delhi',4.0),(14,'Chinese Wok','Mumbai',4.1),(15,'South Spice','Pune',4.2);

-- FOOD TABLE
CREATE TABLE food (
    food_id INT PRIMARY KEY,
    food_name VARCHAR(50),
    category VARCHAR(20),
    price INT
);

INSERT INTO food VALUES
(1,'Pizza','FastFood',250),(2,'Burger','FastFood',120),(3,'Fries','FastFood',90),(4,'Pasta','FastFood',180),
(5,'Sandwich','FastFood',100),(6,'Biryani','Main',220),(7,'Paneer Tikka','Main',200),
(8,'Chicken Curry','Main',260),(9,'Dal Makhani','Main',180),(10,'Naan','Bread',40),
(11,'Cold Drink','Drink',60),(12,'Coffee','Drink',80),(13,'Tea','Drink',40),
(14,'Ice Cream','Dessert',90),(15,'Brownie','Dessert',120),
(16,'Samosa','Snack',30),(17,'Idli','Breakfast',60),(18,'Dosa','Breakfast',90),
(19,'Poha','Breakfast',50),(20,'Upma','Breakfast',60),
(21,'Momos','Snack',110),(22,'Chowmein','Main',140),(23,'Manchurian','Main',160),
(24,'Spring Roll','Snack',120),(25,'Pav Bhaji','Main',150),(26,'Vada Pav','Snack',40),
(27,'Lassi','Drink',70),(28,'Milk Shake','Drink',110),(29,'Falooda','Dessert',140),(30,'Gulab Jamun','Dessert',80);

-- ORDERS TABLE
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    r_id INT,
    patner_id INT,
    amount INT,
    order_date DATE,
    delivery_time INT,
    delivery_rating FLOAT,
    restaurant_rating FLOAT
);

INSERT INTO orders VALUES
(1,1,1,1,450,'2025-01-01',30,4.5,4.2),(2,2,2,2,300,'2025-01-02',28,4.0,4.0),
(3,3,3,3,520,'2025-01-03',35,4.3,4.1),(4,4,4,4,600,'2025-01-04',40,4.6,4.3),
(5,5,5,5,280,'2025-01-05',25,3.9,4.0),(6,6,6,6,360,'2025-01-06',32,4.2,4.1),
(7,7,7,7,410,'2025-01-07',30,4.4,4.4),(8,8,8,8,550,'2025-01-08',38,4.7,4.5),
(9,9,9,9,260,'2025-01-09',22,3.8,3.9),(10,10,10,10,720,'2025-01-10',45,4.8,4.6);

-- ORDER DETAILS TABLE
CREATE TABLE order_details (
    detail_id INT PRIMARY KEY,
    order_id INT,
    food_id INT,
    quantity INT,
    amount INT,
    order_month VARCHAR(10),
    order_time TIME
);

INSERT INTO order_details VALUES
(1,1,1,1,250,'Jan','12:30:00'),(2,1,3,2,180,'Jan','12:30:00'),
(3,2,2,2,240,'Jan','13:00:00'),(4,3,6,2,440,'Jan','14:10:00'),
(5,4,8,2,520,'Jan','15:20:00'),(6,5,5,2,200,'Jan','16:00:00'),
(7,6,7,1,200,'Jan','17:10:00'),(8,7,9,2,360,'Jan','18:40:00'),
(9,8,6,2,440,'Jan','19:00:00'),(10,9,11,2,120,'Jan','20:15:00'),
(11,10,10,4,160,'Jan','21:00:00');

-- DUBLICATE USERS TABLE
CREATE TABLE dublicates (
    dub_id INT PRIMARY KEY,
    name VARCHAR(50),
    phone VARCHAR(15),
    address VARCHAR(100),
    location VARCHAR(50)
);

INSERT INTO dublicates VALUES
(1,'Fake Aman','999001','Unknown','NA'),(2,'Fake Rahul','999002','Unknown','NA'),
(3,'Fake Neha','999003','Unknown','NA'),(4,'Fake Ravi','999004','Unknown','NA'),
(5,'Fake Kunal','999005','Unknown','NA'),(6,'Fake Pooja','999006','Unknown','NA'),
(7,'Fake Ankit','999007','Unknown','NA'),(8,'Fake Vikas','999008','Unknown','NA'),
(9,'Fake Rohit','999009','Unknown','NA'),(10,'Fake Isha','999010','Unknown','NA');

-- DUBLICATE ORDERS TABLE
CREATE TABLE dublicate_order (
    fake_order_id INT PRIMARY KEY,
    fake_user VARCHAR(50),
    fake_address VARCHAR(100),
    amount INT
);

INSERT INTO dublicate_order VALUES
(1,'Fake Aman','No Address',500),(2,'Fake Rahul','No Address',300),(3,'Fake Neha','No Address',450),
(4,'Fake Ravi','No Address',600),(5,'Fake Kunal','No Address',350),(6,'Fake Pooja','No Address',280),
(7,'Fake Ankit','No Address',410),(8,'Fake Vikas','No Address',260),(9,'Fake Rohit','No Address',720);

