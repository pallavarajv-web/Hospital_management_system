create database if not exists Hospital_Management_System ;
use Hospital_Management_System;
create table Patients (
Patient_id int primary key Auto_increment,
Patient_name varchar(15) not null,
Gender varchar(10) not null,
Age int check(Age>0),
city varchar(15) not null,
phone_number varchar (10) unique);
INSERT INTO Patients 
(Patient_name,Gender,Age,City,Phone_number) 
values
('Rahul Sharma','Male',35,'Chennai','9876543201'),
('Vaishu Kumar','Female',28,'Bangalore','9876543203'),
('Rahul Sharma','Male',42,'Chennai','9876543202'),
('hamee','female',26,'chennai','9870543856'),
('Vaishu Kumar','Female',31,'Bangalore','9876543204'),
('pallav','male',27,'chennai','6376589723'),
('mable','female',31,'chennai','9087656787'),
('Priya Singh','Female',29,'Mumbai','9876543205'),
('Arun Kumar','Male',45,'Hyderabad','9876543206'),
('Sneha Patel','Female',32,'Delhi','9876543207'),
('Vikram Rao','Male',50,'Pune','9876543208'),
('Amit Verma','Male',27,'Kolkata','9876543209'),
('Neha Gupta','Female',34,'Ahmedabad','9876543210'),
('Rohan Das','Male',40,'Jaipur','9876543211'),
('Pooja Mehta','Female',26,'Lucknow','9876543212'),
('Karan Shah','Male',38,'Surat','9876543213'),
('Anjali Roy','Female',24,'Bhopal','9876543214'),
('Suresh Kumar','Male',55,'Kochi','9876543215'),
('Deepika Nair','Female',30,'Coimbatore','9876543216'),
('Manoj Reddy','Male',41,'Vijayawada','9876543217'),
('Kavya Iyer','Female',25,'Madurai','9876543218'),
('Ajay Singh','Male',36,'Patna','9876543219'),
('Meera Joshi','Female',33,'Nagpur','9876543220'),
('Nitin Jain','Male',48,'Indore','9876543221'),
('Shweta Kapoor','Female',29,'Kanpur','9876543222'),
('Raj Malhotra','Male',44,'Noida','9876543223'),
('Divya Sharma','Female',37,'Gurgaon','9876543224'),
('Harish Patel','Male',39,'Rajkot','9876543225'),
('Asha Nair','Female',34,'Thrissur','9876543226'),
('Prakash Rao','Male',52,'Mysore','9876543227'),
('Ritu Verma','Female',27,'Nashik','9876543228'),
('Tarun Mehta','Male',31,'Amritsar','9876543229'),
('Sonal Gupta','Female',28,'Varanasi','9876543230'),
('Vivek Sharma','Male',43,'Jodhpur','9876543231'),
('Nisha Singh','Female',30,'Agra','9876543232'),
('Abhishek Jain','Male',35,'Meerut','9876543233'),
('Komal Patel','Female',26,'Vadodara','9876543234'),
('Rakesh Kumar','Male',47,'Ranchi','9876543235'),
('Preeti Das','Female',29,'Bhubaneswar','9876543236'),
('Gaurav Verma','Male',38,'Raipur','9876543237'),
('Monika Sharma','Female',32,'Dehradun','9876543238'),
('Ankit Gupta','Male',24,'Shimla','9876543239'),
('Pallavi Singh','Female',41,'Jammu','9876543240'),
('Ravi Teja','Male',36,'Warangal','9876543241'),
('Keerthi Reddy','Female',27,'Tirupati','9876543242'),
('Sanjay Patel','Male',49,'Udaipur','9876543243'),
('Bhavna Shah','Female',35,'Gwalior','9876543244'),
('Arvind Nair','Male',42,'Salem','9876543245'),
('Lakshmi Devi','Female',31,'Erode','9876543246'),
('Kishore Kumar','Male',53,'Trichy','9876543247'),
('Swathi Rao','Female',28,'Mangalore','9876543248'),
('Hemant Joshi','Male',46,'Belgaum','9876543249'),
('Anu Priya','Female',25,'Hubli','9876543250');
-- total patients
select count(*) as total_patients from Patients;
-- usual checking table
select * from Patients;
-- check for duplicates in patient name
select Patient_name , count(*) from Patients
group by Patient_name
having count(*) >1;
-- check for duplicate in city
select City , count(*) from Patients
group by City 
having count(*)>1;
-- logical operator in where clause
select Patient_name from Patients
where city='chennai' or 'bangalore';
-- using where , group by , having clause
select Patient_name ,count(*)from Patients
where city='chennai'
group by Patient_name
having count(*)>1;
-- limt , offset clause
select * from Patients
limit 5 offset 3;
-- order by
select * from Patients
order by Age
limit 5 offset 3;

create table Doctors(
Doctor_id int primary key auto_increment,
Doctor_name varchar(10) not null,
Specialization varchar(20) not null,
Experience int check(experience>=0),
phone_number varchar(15) unique,
Salary decimal(10,2) check(Salary>0));
INSERT INTO Doctors
(Doctor_name, Specialization, Experience, Phone_number, Salary)
VALUES
('Dr.Rajesh','Cardiology',15,'9000000001',120000.00),
('Dr.Priya','Neurology',10,'9000000002',110000.00),
('Dr.Arun','Orthopedics',12,'9000000003',100000.00),
('Dr.Sneha','Pediatrics',8,'9000000004',90000.00),
('Dr.Vikram','Dermatology',7,'9000000005',85000.00),
('Dr.Kavya','Gynecology',9,'9000000006',95000.00),
('Dr.Amit','ENT',6,'9000000007',80000.00),
('Dr.Meera','Ophthalmology',11,'9000000008',105000.00),
('Dr.Suresh','Oncology',14,'9000000009',125000.00),
('Dr.Deepika ','Psychiatry',5,'9000000010',75000.00),
('Dr.Karthik','Cardiology',13,'9000000011',115000.00),
('Dr.Nisha ','Neurology',9,'9000000012',98000.00),
('Dr.Rohit ','Orthopedics',10,'9000000013',102000.00),
('Dr.Pallavi ','Pediatrics',7,'9000000014',87000.00),
('Dr.Sanjay ','Dermatology',8,'9000000015',88000.00),
('Dr.Lakshmi','Gynecology',12,'9000000016',108000.00),
('Dr.Anil','ENT',6,'9000000017',78000.00),
('Dr.Bhavna ','Ophthalmology',11,'9000000018',101000.00),
('Dr.Vivek','Oncology',16,'9000000019',130000.00),
('Dr.Swathi','Psychiatry',4,'9000000020',72000.00);
-- usual table view
select * from Doctors;
create table Appointments(
Appointment_id int primary key auto_increment,
Patient_id int,
Doctor_id int,
Appointment_Date Date not null,
Appointment_time TIME not null,
Status varchar(20) default 'scheduled',
foreign key (Patient_id) references Patients(Patient_id),
foreign key (Doctor_id) references Doctors(Doctor_id));
desc Appointments;
INSERT INTO Appointments
(Patient_id, Doctor_id, Appointment_date, Appointment_time, Status)
VALUES
(1, 1, '2026-06-01', '09:00:00', 'Completed'),
(2, 2, '2026-06-01', '10:00:00', 'Completed'),
(3, 3, '2026-06-02', '11:00:00', 'Scheduled'),
(4, 4, '2026-06-02', '12:00:00', 'Cancelled'),
(5, 5, '2026-06-03', '09:30:00', 'Completed'),
(6, 6, '2026-06-03', '10:30:00', 'Scheduled'),
(7, 7, '2026-06-04', '11:30:00', 'Completed'),
(8, 8, '2026-06-04', '02:00:00', 'Scheduled'),
(9, 9, '2026-06-05', '03:00:00', 'Completed'),
(10, 10, '2026-06-05', '04:00:00', 'Cancelled');
select count(*) from Appointments;
select * from Appointments;
INSERT INTO Appointments
(Patient_id, Doctor_id, Appointment_date, Appointment_time, Status)
VALUES
(11,11,'2026-06-06','09:00:00','Completed'),
(12,12,'2026-06-06','10:00:00','Scheduled'),
(13,13,'2026-06-07','11:00:00','Completed'),
(14,14,'2026-06-07','12:00:00','Cancelled'),
(15,15,'2026-06-08','09:30:00','Completed'),
(16,16,'2026-06-08','10:30:00','Scheduled'),
(17,17,'2026-06-09','11:30:00','Completed'),
(18,18,'2026-06-09','14:00:00','Scheduled'),
(19,19,'2026-06-10','15:00:00','Completed'),
(20,20,'2026-06-10','16:00:00','Cancelled'),

(21,1,'2026-06-11','09:00:00','Completed'),
(22,2,'2026-06-11','10:00:00','Scheduled'),
(23,3,'2026-06-12','11:00:00','Completed'),
(24,4,'2026-06-12','12:00:00','Cancelled'),
(25,5,'2026-06-13','09:30:00','Completed'),
(26,6,'2026-06-13','10:30:00','Scheduled'),
(27,7,'2026-06-14','11:30:00','Completed'),
(28,8,'2026-06-14','14:00:00','Scheduled'),
(29,9,'2026-06-15','15:00:00','Completed'),
(30,10,'2026-06-15','16:00:00','Cancelled'),

(31,11,'2026-06-16','09:00:00','Completed'),
(32,12,'2026-06-16','10:00:00','Scheduled'),
(33,13,'2026-06-17','11:00:00','Completed'),
(34,14,'2026-06-17','12:00:00','Cancelled'),
(35,15,'2026-06-18','09:30:00','Completed'),
(36,16,'2026-06-18','10:30:00','Scheduled'),
(37,17,'2026-06-19','11:30:00','Completed'),
(38,18,'2026-06-19','14:00:00','Scheduled'),
(39,19,'2026-06-20','15:00:00','Completed'),
(40,20,'2026-06-20','16:00:00','Cancelled'),

(41,1,'2026-06-21','09:00:00','Completed'),
(42,2,'2026-06-21','10:00:00','Scheduled'),
(43,3,'2026-06-22','11:00:00','Completed'),
(44,4,'2026-06-22','12:00:00','Cancelled'),
(45,5,'2026-06-23','09:30:00','Completed'),
(46,6,'2026-06-23','10:30:00','Scheduled'),
(47,7,'2026-06-24','11:30:00','Completed'),
(48,8,'2026-06-24','14:00:00','Scheduled'),
(49,9,'2026-06-25','15:00:00','Completed'),
(50,10,'2026-06-25','16:00:00','Cancelled');
select count(*) from Appointments;
create table Admission(
Admission_id int primary key auto_increment,
Patient_id int not null,
Doctor_id int not null,
Admission_date date not null,
Discharge_date date,
Room_no varchar(10),
Diagnosis varchar(100),
foreign key (Patient_id) references Patients(Patient_id),
foreign key (Doctor_id) references Doctors(Doctor_id));
INSERT INTO Admission
(Patient_id, Doctor_id, Admission_date, Discharge_date, Room_no, Diagnosis)
VALUES
(1,1,'2026-06-01','2026-06-05','A101','Fever'),
(2,2,'2026-06-02','2026-06-06','A102','Diabetes'),
(3,3,'2026-06-03','2026-06-07','A103','Hypertension'),
(4,4,'2026-06-04','2026-06-08','A104','Asthma'),
(5,5,'2026-06-05','2026-06-09','A105','Migraine'),
(6,6,'2026-06-06','2026-06-10','B101','Fracture'),
(7,7,'2026-06-07','2026-06-11','B102','Pneumonia'),
(8,8,'2026-06-08','2026-06-12','B103','Kidney Stone'),
(9,9,'2026-06-09','2026-06-13','B104','Heart Disease'),
(10,10,'2026-06-10','2026-06-14','B105','Infection');
select * from Admission;
INSERT INTO Admission
(Patient_id, Doctor_id, Admission_date, Discharge_date, Room_no, Diagnosis)
VALUES
(11,11,'2026-06-11','2026-06-15','C101','Fever'),
(12,12,'2026-06-12','2026-06-16','C102','Diabetes'),
(13,13,'2026-06-13','2026-06-17','C103','Asthma'),
(14,14,'2026-06-14','2026-06-18','C104','Migraine'),
(15,15,'2026-06-15','2026-06-19','C105','Fracture'),
(16,16,'2026-06-16','2026-06-20','D101','Pneumonia'),
(17,17,'2026-06-17','2026-06-21','D102','Kidney Stone'),
(18,18,'2026-06-18','2026-06-22','D103','Infection'),
(19,19,'2026-06-19','2026-06-23','D104','Heart Disease'),
(20,20,'2026-06-20','2026-06-24','D105','Hypertension'),
(21,1,'2026-06-21','2026-06-25','E101','Fever'),
(22,2,'2026-06-22','2026-06-26','E102','Diabetes'),
(23,3,'2026-06-23','2026-06-27','E103','Asthma'),
(24,4,'2026-06-24','2026-06-28','E104','Migraine'),
(25,5,'2026-06-25','2026-06-29','E105','Fracture'),
(26,6,'2026-06-26','2026-06-30','F101','Pneumonia'),
(27,7,'2026-06-27','2026-07-01','F102','Kidney Stone'),
(28,8,'2026-06-28','2026-07-02','F103','Infection'),
(29,9,'2026-06-29','2026-07-03','F104','Heart Disease'),
(30,10,'2026-06-30','2026-07-04','F105','Hypertension');
select * from Admission;
INSERT INTO Admission
(Patient_id, Doctor_id, Admission_date, Discharge_date, Room_no, Diagnosis)
VALUES
(31,11,'2026-07-01','2026-07-05','G101','Fever'),
(32,12,'2026-07-02','2026-07-06','G102','Diabetes'),
(33,13,'2026-07-03','2026-07-07','G103','Asthma'),
(34,14,'2026-07-04','2026-07-08','G104','Migraine'),
(35,15,'2026-07-05','2026-07-09','G105','Fracture'),
(36,16,'2026-07-06','2026-07-10','H101','Pneumonia'),
(37,17,'2026-07-07','2026-07-11','H102','Kidney Stone'),
(38,18,'2026-07-08','2026-07-12','H103','Infection'),
(39,19,'2026-07-09','2026-07-13','H104','Heart Disease'),
(40,20,'2026-07-10','2026-07-14','H105','Hypertension'),
(41,1,'2026-07-11','2026-07-15','I101','Fever'),
(42,2,'2026-07-12','2026-07-16','I102','Diabetes'),
(43,3,'2026-07-13','2026-07-17','I103','Asthma'),
(44,4,'2026-07-14','2026-07-18','I104','Migraine'),
(45,5,'2026-07-15','2026-07-19','I105','Fracture'),
(46,6,'2026-07-16','2026-07-20','J101','Pneumonia'),
(47,7,'2026-07-17','2026-07-21','J102','Kidney Stone'),
(48,8,'2026-07-18','2026-07-22','J103','Infection'),
(49,9,'2026-07-19','2026-07-23','J104','Heart Disease'),
(50,10,'2026-07-20','2026-07-24','J105','Hypertension');
select count(*) as total_admission from Admission;
create table Billing(
Bill_id int primary key auto_increment,
Patient_id int not null,
Admission_id int not null,
Bill_date date not null,
Amount decimal(10,2) not null,
Payment_Status varchar(20),
foreign key (Patient_id) references Patients(Patient_id),
foreign key (Admission_id) references Admission(Admission_id));
INSERT INTO Billing
(Patient_id, Admission_id, Bill_Date, Amount, Payment_Status)
VALUES
(1,1,'2026-06-05',5000,'Paid'),
(2,2,'2026-06-06',7500,'Paid'),
(3,3,'2026-06-07',6200,'Pending'),
(4,4,'2026-06-08',8400,'Paid'),
(5,5,'2026-06-09',4500,'Pending'),
(6,6,'2026-06-10',12000,'Paid'),
(7,7,'2026-06-11',9800,'Paid'),
(8,8,'2026-06-12',15000,'Pending'),
(9,9,'2026-06-13',20000,'Paid'),
(10,10,'2026-06-14',6500,'Pending'),

(11,11,'2026-06-15',7000,'Paid'),
(12,12,'2026-06-16',8500,'Paid'),
(13,13,'2026-06-17',5500,'Pending'),
(14,14,'2026-06-18',9200,'Paid'),
(15,15,'2026-06-19',11000,'Paid'),
(16,16,'2026-06-20',13500,'Pending'),
(17,17,'2026-06-21',8900,'Paid'),
(18,18,'2026-06-22',7600,'Pending'),
(19,19,'2026-06-23',17500,'Paid'),
(20,20,'2026-06-24',9900,'Paid'),

(21,21,'2026-06-25',6000,'Pending'),
(22,22,'2026-06-26',8200,'Paid'),
(23,23,'2026-06-27',9400,'Paid'),
(24,24,'2026-06-28',4800,'Pending'),
(25,25,'2026-06-29',12500,'Paid');
INSERT INTO Billing
(Patient_id, Admission_id, Bill_Date, Amount, Payment_Status)
VALUES
(26,26,'2026-06-30',13800,'Paid'),
(27,27,'2026-07-01',7200,'Pending'),
(28,28,'2026-07-02',8100,'Paid'),
(29,29,'2026-07-03',16500,'Paid'),
(30,30,'2026-07-04',10300,'Pending'),

(31,31,'2026-07-05',5800,'Paid'),
(32,32,'2026-07-06',8700,'Paid'),
(33,33,'2026-07-07',9300,'Pending'),
(34,34,'2026-07-08',6900,'Paid'),
(35,35,'2026-07-09',14000,'Paid'),

(36,36,'2026-07-10',15200,'Pending'),
(37,37,'2026-07-11',7800,'Paid'),
(38,38,'2026-07-12',8600,'Paid'),
(39,39,'2026-07-13',19000,'Pending'),
(40,40,'2026-07-14',9700,'Paid'),

(41,41,'2026-07-15',6100,'Paid'),
(42,42,'2026-07-16',8400,'Pending'),
(43,43,'2026-07-17',9100,'Paid'),
(44,44,'2026-07-18',5300,'Paid'),
(45,45,'2026-07-19',12800,'Pending'),

(46,46,'2026-07-20',14500,'Paid'),
(47,47,'2026-07-21',7900,'Paid'),
(48,48,'2026-07-22',8800,'Pending'),
(49,49,'2026-07-23',18500,'Paid'),
(50,50,'2026-07-24',10200,'Paid');
select count(*)  as total_billing from Billing;
-- start with sql queries select,where, order by, group by,having, joins, subqueries, limit , offset
 -- view all patients
 select * from Patients;
 -- view all doctors
 select * from Doctors;
 -- patients older than 25
 select * from Patients
 where Age>40;
 -- female patients
 select * from Patients
 where Gender= 'female';
 -- doctor from neurology
 select * from Doctors
 where Specialization='neurology';
 -- billing amount greater than 15k
 select * from Billing
 where Amount >15000;
 -- sort patients by age
select * from Patients
order by age desc;
--  skip 3 offset and restrict with 5 limit
 select * from Patients
 order by age desc
 limit 5 offset 3;
 -- count total patients
 select count(*) as total_patients from patients;
 -- count total doctors
 select count(*) as total_doctor from doctors;
 -- total billing amount
 select sum(amount)as total_amount from billing;
 -- average patient age
 select avg(age) as average_age from patients;
 -- average bill amount
 select avg( amount) as average_amount from billing;
 -- youngest patient
 select min(age) as youngest_patient from patients;
 -- oldest patient
 select max(age) as oldest_patient from patients;
 -- min bill amount
 select min(amount) as lowest_bill from billing;
 -- max bill amaount
 select max(amount) as highest_bill from billing;
 -- combined 
 select count(*) as totalbills,
 sum(amount) as revenue,
 avg(amount) as averagebill,
 min(amount) as lowestbill,
 max(amount) as highestbill from billing;
 -- count patients by gender
 select gender, count(*)  as total_patients from patients
  group by gender;
  
 -- count doctor by specialization
 select Specialization , count(*) as total_doctors from Doctors
 group by Specialization;
 -- total revenue by admission
 select Admission_id , sum(Amount) as revenue from billing
 group by Admission_id;
 -- average age by gender
 select gender , avg(age) as average_age from patients
 group by gender;
 -- having clause
 -- cities having more than 2 patients
 select City ,count(*) as total_patients from patients
 group by city
 having count(*) >1;
 -- specialization having more than 1 doctor
 select specialization, count(*) as total_doctors from doctors
 group by specialization
 having count(*) >1;
 -- inner join
 select p.Patient_id,p.Patient_name,a.Appointment_id,a.Doctor_id,a.Appointment_Date from Patients as p
 inner join Appointments as a
 on p.Patient_id=a.Patient_id;
 -- left join
 select p.Patient_id,p.Patient_name,a.Appointment_id,a.Doctor_id,a.Appointment_Date from Patients as p
 left join Appointments as a
 on p.Patient_id=a.Patient_id;
 -- right join
 select p.Patient_id,p.Patient_name,a.Appointment_id,a.Doctor_id,a.Appointment_Date from Patients as p
 right join Appointments as a
 on p.Patient_id=a.Patient_id;
 -- sub query
 -- patients with above avg age
 SELECT * FROM patients
WHERE Age > ( SELECT AVG(Age) FROM patients);
-- patients who have billing records
 SELECT * FROM patients
WHERE patient_id IN (SELECT patient_id FROM billing);
-- patients who are not admitted
select * from patients
where Patient_id not in(select patient_id  from admission);
-- just for information
select  count(*) patient_id from admission;
select count(*)patient_id from patients;
-- show patient + avg age comparison
select patient_id,age,(select avg(age) from patients) as avg_age from patients;
-- patient with highest bill payment
select * from patients
where patient_id=(select patient_id from billing
 where amount = (select max(amount) from billing));
 -- information just how its works
 select max(amount) from billing;
 select patient_id from billing;
 -- Business Analytics Queries
  -- 1. doctor with most patients
  select d.doctor_id,d.doctor_name, count(a.patient_id)as total_patients from doctors d
  join appointments a
 on d.doctor_id=a.doctor_id
 group by d.doctor_id,d.doctor_name
 order by total_patients desc
 limit 1;
 -- 2 .total hospital revenue
 select sum(amount) as total_hospital_revenue from billing;
 -- 3 only paid revenue
 select sum(amount) as total_paid_revenue from billing
 where Payment_Status='paid';
 -- 4 average length of stay
  select avg(datediff(discharge_date,admission_date)) As average_stay_days from admission;
  -- 5 monthly admission
  SELECT MONTH(admission_date) AS month_no, COUNT(*) AS total_admissions
FROM Admission
GROUP BY MONTH(admission_date)
ORDER BY month_no;
-- department wise patient count
SELECT d.specialization,COUNT(a.patient_id) AS patient_count
FROM Admission a
JOIN Doctors d
ON a.doctor_id = d.doctor_id
GROUP BY d.specialization
ORDER BY patient_count DESC;
-- top 5 paying patients
SELECT p.patient_name,SUM(b.amount) AS total_paid
FROM Patients p
JOIN Billing b
ON p.patient_id = b.patient_id
GROUP BY p.patient_id, p.patient_name
ORDER BY total_paid DESC
LIMIT 5;
-- top 5 revenue generating doctors
SELECT d.doctor_name,SUM(b.amount) AS total_revenue
FROM Doctors d
JOIN Admission a
    ON d.doctor_id = a.doctor_id
JOIN Billing b
    ON a.patient_id = b.patient_id
GROUP BY d.doctor_id, d.doctor_name
ORDER BY total_revenue DESC
LIMIT 5;
 


 
 
 
 














