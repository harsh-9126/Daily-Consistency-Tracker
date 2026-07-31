# Daily Consistency Tracker - Productivity & Habit Management System

A full-stack web-based productivity and habit tracking application developed using **Jakarta Servlet, JSP, and JDBC**. The system enables users to manage daily tasks, track their consistency, monitor progress through analytics, and download personalized reports while maintaining a history of completed tasks.

---

## 🚀 Features

### 👤 User Features
- Register & Login
- Session-Based Authentication
- Add New Tasks
- Update Existing Tasks
- Delete Tasks
- Start Tasks
- Complete Tasks
- View Task History
- Download Analytics Report (PDF)
- Download Task History Report (PDF)

---

### 📋 Task Management

- Create Daily Tasks
- Automatic Priority-Based Point Allocation
- Task Status Management
  - Pending
  - Running
  - Completed
- Duplicate Task Prevention
- Personalized Task Dashboard

---

### 📊 Analytics Features

- Total Tasks
- Completed Tasks
- Pending Tasks
- Running Tasks
- Total Score Tracking
- Personalized User Analytics
- Performance Summary
- PDF Analytics Report Generation

---

### 🔐 Security Features

- Session-Based Authentication
- Authentication Filter
- Protected User Dashboard
- User-Specific Data Access

---

### ⚙️ Backend Features

- MVC Architecture
- CRUD Operations
- JDBC Database Connectivity
- DAO Design Pattern
- Task History Management
- PDF Report Generation using iText
- MySQL Database Integration

---

# 🛠 Tech Stack

- Java
- Jakarta Servlet
- JSP
- JDBC
- MySQL
- HTML5
- CSS3
- Apache Tomcat 10
- iText PDF
- Git
- GitHub

---

# 📂 Project Structure

```text
src
└── java
    └── com.dct
        ├── controller
        ├── dao
        ├── filter
        ├── model
        └── util

web
├── CSS
├── JSP
└── WEB-INF
```

---

# 📌 Core Functionalities

## Authentication

| Feature | Description |
|----------|-------------|
| Register | Create New User Account |
| Login | Secure User Login |
| Logout | Session Termination |

---

## Task Management

| Feature | Description |
|----------|-------------|
| Add Task | Create New Daily Task |
| Update Task | Modify Existing Task |
| Delete Task | Remove Task |
| Start Task | Move Task to Running Bucket |
| Complete Task | Mark Task as Completed |

---

## Task Buckets

| Bucket | Description |
|---------|-------------|
| Pending | Newly Created Tasks |
| Running | Tasks Currently in Progress |
| Completed | Successfully Completed Tasks |

---

## Analytics

The application provides personalized analytics including:

- Total Tasks
- Completed Tasks
- Pending Tasks
- Running Tasks
- Total Score
- Task Completion Summary

---

## Reports

Users can download:

- Analytics Report (PDF)
- Task History Report (PDF)

Generated using **iText PDF**.

---

# 🗄 Database

MySQL

### Main Tables

- Users
- Tasks
- Task_History

---

# 📈 Task Workflow

```text
Register/Login
        │
        ▼
    Dashboard
        │
        ▼
     Add Task
        │
        ▼
 Pending Bucket
        │
    Start Task
        │
        ▼
 Running Bucket
        │
 Complete Task
        │
        ▼
Completed Bucket
        │
        ▼
Points Updated
        │
        ▼
Analytics Updated
        │
        ▼
History Stored
        │
        ▼
Download PDF Reports
```

---

# 🎯 Points System

Points are assigned automatically based on task priority.

| Priority | Points |
|----------|--------|
| High | 15 |
| Medium | 10 |
| Low | 5 |

The total score increases only after a task is marked as **Completed**.

---

# 🧪 Testing

The application has been tested for:

- User Authentication
- Session Management
- CRUD Operations
- Task Lifecycle
- Analytics Generation
- PDF Report Download
- Database Operations

---

# ▶️ Running the Project

### Clone the Repository

```bash
git clone https://github.com/harsh-9126/Daily-Consistency-Tracker.git
```

### Open in Apache NetBeans

Import the project into Apache NetBeans.

---

### Configure MySQL

Create a database named:

```sql
daily_consistency_tracker
```

Update database credentials in:

```java
DBConnection.java
```

---

### Configure Apache Tomcat

- Install Apache Tomcat 10.x
- Add the server in NetBeans
- Set it as the target server

---

### Run the Project

Open in browser:

```
http://localhost:8080/DailyConsistencyTracker
```

---

# 🔮 Future Enhancements

- Daily Streak Tracking
- Achievement Badges
- Calendar Integration
- Email Notifications
- Weekly & Monthly Reports
- Interactive Charts & Graphs
- Mobile Responsive UI
- Dark Mode

---

# 👨‍💻 Author

**Harsh Jani**

B.Tech – Information Technology

Dharmsinh Desai University

---
