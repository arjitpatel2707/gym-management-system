CREATE DATABASE IF NOT EXISTS gym_management CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE gym_management;

CREATE TABLE users (
 id INT AUTO_INCREMENT PRIMARY KEY,
 username VARCHAR(100) NOT NULL UNIQUE,
 password VARCHAR(255) NOT NULL,
 role ENUM('admin','member') NOT NULL DEFAULT 'member',
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE membership_plans (
 id INT AUTO_INCREMENT PRIMARY KEY,
 plan_name VARCHAR(100) NOT NULL,
 price DECIMAL(10,2) NOT NULL DEFAULT 0,
 duration_months INT NOT NULL,
 description TEXT NULL,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE trainers (
 id INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100) NOT NULL,
 email VARCHAR(100) NULL,
 phone VARCHAR(15) NULL,
 specialization VARCHAR(100) NULL,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE members (
 id INT AUTO_INCREMENT PRIMARY KEY,
 user_id INT NULL UNIQUE,
 plan_id INT NULL,
 trainer_id INT NULL,
 full_name VARCHAR(100) NOT NULL,
 email VARCHAR(100) NOT NULL,
 phone VARCHAR(15) NULL,
 gender VARCHAR(20) NULL,
 join_date DATE NULL,
 start_date DATE NULL,
 end_date DATE NULL,
 status ENUM('active','inactive') NOT NULL DEFAULT 'active',
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_member_user FOREIGN KEY(user_id) REFERENCES users(id) ON DELETE SET NULL,
 CONSTRAINT fk_member_plan FOREIGN KEY(plan_id) REFERENCES membership_plans(id) ON DELETE SET NULL,
 CONSTRAINT fk_member_trainer FOREIGN KEY(trainer_id) REFERENCES trainers(id) ON DELETE SET NULL,
 INDEX idx_member_status(status), INDEX idx_member_expiry(end_date)
) ENGINE=InnoDB;

CREATE TABLE payments (
 id INT AUTO_INCREMENT PRIMARY KEY,
 member_id INT NOT NULL,
 amount DECIMAL(10,2) NOT NULL,
 payment_date DATE NOT NULL,
 payment_method VARCHAR(50) NULL,
 transaction_id VARCHAR(100) NULL,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_payment_member FOREIGN KEY(member_id) REFERENCES members(id) ON DELETE RESTRICT,
 INDEX idx_payment_date(payment_date)
) ENGINE=InnoDB;

CREATE TABLE attendance (
 id INT AUTO_INCREMENT PRIMARY KEY,
 member_id INT NOT NULL,
 attendance_date DATE NOT NULL,
 check_in TIME NULL,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_attendance_member FOREIGN KEY(member_id) REFERENCES members(id) ON DELETE CASCADE,
 UNIQUE KEY unique_member_day(member_id,attendance_date)
) ENGINE=InnoDB;

-- Demo accounts: admin / admin123 and aarav / member123. Change both passwords before any public deployment.
INSERT INTO users(username,password,role) VALUES
('admin','$2y$12$D2q0IeBuXBr6f3RteD1O6uea8AGoM5kGwXlGGsk68yV4oxZwiEfCO','admin'),
('aarav','$2y$12$YnOWU.1W3VhNjzuIAbH2TOf1FvM8Y0D.Rr5gFWzEEKcNR1YLW0Gki','member');

INSERT INTO membership_plans(plan_name,price,duration_months,description) VALUES
('Monthly Starter',1200,1,'Full gym access for one month.'),
('Quarterly Strength',3200,3,'Three months of gym access.'),
('Half-Year Performance',5900,6,'Six months of gym access.'),
('Annual Elite',10500,12,'Twelve months of gym access.');

INSERT INTO trainers(name,email,phone,specialization) VALUES
('Rahul Sharma','rahul@example.com','9876543210','Strength training'),
('Priya Verma','priya@example.com','9876543211','Mobility and conditioning');

INSERT INTO members(user_id,full_name,email,phone,gender,plan_id,trainer_id,join_date,start_date,end_date,status) VALUES
(2,'Aarav Mehta','aarav@example.com','9876500001','Male',2,1,CURDATE(),CURDATE(),DATE_ADD(CURDATE(),INTERVAL 3 MONTH),'active'),
(NULL,'Ananya Singh','ananya@example.com','9876500002','Female',1,2,CURDATE(),CURDATE(),DATE_ADD(CURDATE(),INTERVAL 1 MONTH),'active'),
(NULL,'Kabir Khan','kabir@example.com','9876500003','Male',3,1,CURDATE(),DATE_SUB(CURDATE(),INTERVAL 7 MONTH),DATE_SUB(CURDATE(),INTERVAL 1 MONTH),'inactive');

INSERT INTO payments(member_id,amount,payment_date,payment_method,transaction_id) VALUES
(1,3200,CURDATE(),'UPI','DEMO-UPI-001'),
(2,1200,CURDATE(),'Cash','DEMO-CASH-002');

INSERT INTO attendance(member_id,attendance_date,check_in) VALUES
(1,CURDATE(),CURTIME()),(2,CURDATE(),CURTIME());
