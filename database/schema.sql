CREATE DATABASE IF NOT EXISTS venub_care CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE venub_care;

DROP TABLE IF EXISTS payments, prescriptions, appointments, doctors, patients, admin, departments, users;

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(120) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  role ENUM('admin','doctor','patient') NOT NULL,
  phone VARCHAR(30),
  status TINYINT DEFAULT 1,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  description TEXT,
  icon VARCHAR(20) DEFAULT '🏥',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE patients (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NULL,
  name VARCHAR(120) NOT NULL,
  email VARCHAR(150),
  phone VARCHAR(30),
  nic VARCHAR(20),
  gender ENUM('Male','Female','Other'),
  dob DATE,
  blood_group VARCHAR(5),
  address TEXT,
  emergency_contact VARCHAR(30),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
);

CREATE TABLE doctors (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NULL,
  department_id INT NOT NULL,
  name VARCHAR(120) NOT NULL,
  email VARCHAR(150),
  phone VARCHAR(30),
  qualification VARCHAR(160) NOT NULL,
  experience INT DEFAULT 0,
  consultation_fee DECIMAL(10,2) DEFAULT 0,
  bio TEXT,
  photo VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL,
  FOREIGN KEY (department_id) REFERENCES departments(id) ON DELETE CASCADE
);

CREATE TABLE appointments (
  id INT AUTO_INCREMENT PRIMARY KEY,
  patient_id INT NOT NULL,
  doctor_id INT NOT NULL,
  department_id INT NOT NULL,
  appointment_date DATE NOT NULL,
  appointment_time TIME NOT NULL,
  reason TEXT,
  status ENUM('Pending','Confirmed','Completed','Cancelled') DEFAULT 'Pending',
  diagnosis TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (patient_id) REFERENCES patients(id) ON DELETE CASCADE,
  FOREIGN KEY (doctor_id) REFERENCES doctors(id) ON DELETE CASCADE,
  FOREIGN KEY (department_id) REFERENCES departments(id) ON DELETE CASCADE
);

CREATE TABLE prescriptions (
  id INT AUTO_INCREMENT PRIMARY KEY,
  appointment_id INT NOT NULL,
  patient_id INT NOT NULL,
  doctor_id INT NOT NULL,
  medicines TEXT NOT NULL,
  notes TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (appointment_id) REFERENCES appointments(id) ON DELETE CASCADE,
  FOREIGN KEY (patient_id) REFERENCES patients(id) ON DELETE CASCADE,
  FOREIGN KEY (doctor_id) REFERENCES doctors(id) ON DELETE CASCADE
);

CREATE TABLE payments (
  id INT AUTO_INCREMENT PRIMARY KEY,
  appointment_id INT NOT NULL,
  patient_id INT NOT NULL,
  amount DECIMAL(10,2) NOT NULL,
  payment_method VARCHAR(40) DEFAULT 'Cash',
  status ENUM('Paid','Pending') DEFAULT 'Pending',
  paid_at DATETIME NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (appointment_id) REFERENCES appointments(id) ON DELETE CASCADE,
  FOREIGN KEY (patient_id) REFERENCES patients(id) ON DELETE CASCADE
);

CREATE TABLE admin (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  designation VARCHAR(100) DEFAULT 'System Administrator',
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

INSERT INTO users (name,email,password,role,phone) VALUES
('Admin User','admin@venubcare.lk','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','admin','+94 77 100 2000'),
('Dr. Nimal Perera','nimal@venubcare.lk','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','doctor','+94 77 234 1001'),
('Kavindu Samarasinghe','patient@venubcare.lk','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','patient','+94 71 222 3333');

INSERT INTO admin (user_id) VALUES (1);

INSERT INTO departments (name,description,icon) VALUES
('Cardiology','Heart care, ECG, hypertension and cardiac consultations.','❤️'),
('Neurology','Brain, spine, nerve and headache treatment.','🧠'),
('Dental','Dental cleaning, fillings, braces and oral surgery.','🦷'),
('Pediatrics','Child health, vaccination and newborn care.','🧸'),
('Orthopedics','Bone, joint, fracture and sports injury care.','🦴'),
('Eye Care','Vision checks, cataract and eye disease treatment.','👁️'),
('Emergency','24/7 emergency response linked with Sri Lanka 1990 services.','🚑'),
('ENT','Ear, nose and throat specialist care.','👂');

INSERT INTO patients (user_id,name,email,phone,nic,gender,dob,blood_group,address,emergency_contact) VALUES
(3,'Kavindu Samarasinghe','patient@venubcare.lk','+94 71 222 3333','200012345678','Male','2000-05-12','O+','Colombo 05, Sri Lanka','+94 77 999 8888'),
(NULL,'Ayesha Fernando','ayesha@example.lk','+94 76 222 1111','198956789V','Female','1989-07-03','A+','Nugegoda, Sri Lanka','+94 77 100 3000');

INSERT INTO doctors (user_id,department_id,name,email,phone,qualification,experience,consultation_fee,bio) VALUES
(2,1,'Dr. Nimal Perera','nimal@venubcare.lk','+94 77 234 1001','MBBS, MD Cardiology',15,3500,'Senior cardiologist serving Colombo patients for over 15 years.'),
(NULL,2,'Dr. Kasuni Fernando','kasuni@venubcare.lk','+94 77 234 1002','MBBS, MD Neurology',11,4000,'Consultant neurologist specialising in migraine and stroke care.'),
(NULL,3,'Dr. Chamara Silva','chamara@venubcare.lk','+94 77 234 1003','BDS, MDS',9,2500,'Dental surgeon focused on family dental care.'),
(NULL,4,'Dr. Dilani Jayasinghe','dilani@venubcare.lk','+94 77 234 1004','MBBS, DCH',12,3000,'Pediatrician for child wellness and vaccinations.'),
(NULL,5,'Dr. Ruwan Wijesinghe','ruwan@venubcare.lk','+94 77 234 1005','MBBS, MS Orthopedics',14,3500,'Orthopedic surgeon for fractures and joint care.');

INSERT INTO appointments (patient_id,doctor_id,department_id,appointment_date,appointment_time,reason,status,diagnosis) VALUES
(1,1,1,CURDATE(),'09:30:00','Chest discomfort and routine checkup','Confirmed',''),
(2,3,3,CURDATE(),'11:00:00','Tooth pain','Pending',''),
(1,4,4,DATE_ADD(CURDATE(), INTERVAL 2 DAY),'15:00:00','Child vaccination advice','Pending','');

INSERT INTO payments (appointment_id,patient_id,amount,payment_method,status,paid_at) VALUES
(1,1,3500,'Cash','Paid',NOW()),
(2,2,2500,'Card','Pending',NULL);

INSERT INTO prescriptions (appointment_id,patient_id,doctor_id,medicines,notes) VALUES
(1,1,1,'Aspirin 75mg - once daily after dinner\nAtorvastatin 10mg - nightly','Reduce salt intake and review in two weeks.');
