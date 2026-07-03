# VenuB Care - Hospital Management System

A responsive PHP + MySQL hospital management system for **VenuB Care**, Colombo, Sri Lanka.

## Run on XAMPP
1. Copy the `VenuB-Care` folder into `xampp/htdocs/`.
2. Start Apache and MySQL in XAMPP.
3. Open phpMyAdmin and import `database/schema.sql`.
4. Visit `http://localhost/VenuB-Care/`.

## Demo Logins
All seeded accounts use password: `password`

- Admin: `admin@venubcare.lk`
- Doctor: `nimal@venubcare.lk`
- Patient: `patient@venubcare.lk`

## Features
- Role-based admin, doctor, patient dashboards
- CRUD for doctors, patients, departments, appointments, prescriptions, payments
- Login, registration, password hashing, sessions, CSRF protection
- Prepared statements, search, pagination, flash messages
- Responsive portfolio-ready UI with Sri Lankan hospital details
