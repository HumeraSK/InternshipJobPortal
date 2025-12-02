# Internship Job Portal

A **JSP + Servlet + MySQL** web application for managing internships.  
Supports **admin and user roles**, internship CRUD, and applications.

---

## Features

### Admin
- Admin Dashboard
- Add / Edit / Delete Internships
- View All Applications

### User
- User Dashboard
- View Available Internships
- Apply for Internships
- View My Applications

---

## Screenshots

### Welcome Page
![Welcome](screenshots/welcome.png)

### Login Page
![Login](screenshots/login.png)

### Register Page
![Register](screenshots/register.png)

### Admin Dashboard
![Admin Dashboard](screenshots/adminDashboard.png)

### All Internships
![Internships](screenshots/internships.png)

### Add Internship
![Add Internship](screenshots/addinternship.png)

### All Applications
![All Applications](screenshots/allapplications.png)

### User Dashboard
![User Dashboard](screenshots/userDashboard.png)

### Available Internships
![Available Internships](screenshots/availableinternships.png)

### My Applications
![My Applications](screenshots/myapplications.png)

---

## Database Setup

```sql
CREATE DATABASE jobportal;

USE jobportal;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(150),
    password VARCHAR(100),
    role VARCHAR(10)
);

CREATE TABLE internships (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200),
    company VARCHAR(150),
    location VARCHAR(100),
    stipend VARCHAR(50),
    duration VARCHAR(50),
    description TEXT,
    created_by INT
);

-- Add sample admin
INSERT INTO users(name,email,password,role) VALUES('Admin','admin@jobportal.com','admin123','admin');
```

### Technology Stack

- Backend: Java Servlet + JSP
- Database: MySQL
- Server: Apache Tomcat
- Frontend: HTML + CSS

### How to Run

- Import the project into Eclipse IDE.
- Set up MySQL database using the above scripts.
- Run on Tomcat Server.
- Access via http://localhost:8080/InternshipJobPortal.


### After creating the README, commit and push:

```bash
git add README.md
git commit -m "Add README with screenshots and setup instructions"
git push
