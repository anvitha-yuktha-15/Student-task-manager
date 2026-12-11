# StudyFlow – Student Task Management System

StudyFlow is a modern, responsive, full-stack student task and productivity management web application designed for students preparing for internship and capstone presentations. It pairs a **React 18** Single Page Application with a layered **Spring Boot 3** REST API backend backed by **MySQL 8.0**.

---

## ⚡ Quick Start Guide (Run in 3 Steps)

### Prerequisites Check
Make sure you have installed:
- **Java 17 or higher** (`java -version`)
- **Apache Maven** (`mvn -v`)
- **Node.js v18+ & npm** (`node -v`, `npm -v`)
- **MySQL 8.0 Server** running on `localhost:3306`

---

### Step 1: Initialize MySQL Database
Open your MySQL terminal or MySQL Workbench:
```sql
CREATE DATABASE IF NOT EXISTS studyflow_db;
USE studyflow_db;
source database/schema.sql;
source database/data.sql;
```
*(Database connection details in `backend/src/main/resources/application.properties`: user `root`, password `root`)*

---

### Step 2: Start Spring Boot Backend
Open a terminal in the project root:
```bash
cd StudyFlow/backend
mvn clean spring-boot:run
```
> **Backend URL:** `http://localhost:8080/api`

---

### Step 3: Start React Frontend
Open a separate terminal in the project root:
```bash
cd StudyFlow/frontend
npm install
npm run dev
```
> **Frontend URL:** `http://localhost:5173`

Open your web browser at **`http://localhost:5173`** and log in with any demo account below, or click **"Fill Demo Login"**:
- **Email:** `alex@student.edu` | **Password:** `password123`
- **Email:** `sarah@student.edu` | **Password:** `password123`
- **Email:** `demo.student@university.edu` | **Password:** `password123`

---

## 1. Project Objectives

- **Centralized Task Management:** Provide students with a single platform to track coursework across Study, Assignments, Projects, and Personal activities.
- **Deadline & Priority Awareness:** Help students prioritize urgent work with visual badges (High, Medium, Low) and due-date alerts.
- **Progress Tracking:** Give immediate feedback through real-time semester progress bars and metric overview cards.
- **Data Isolation & Integrity:** Guarantee that each registered student securely accesses only their own tasks via relational database modeling.

---

## 2. Technology Stack

### Frontend
- **React.js 18** (Vite build system)
- **HTML5 & CSS3** (Custom responsive design system)
- **JavaScript (ES6+)**
- **Axios** (HTTP client with JWT interceptors)
- **React Router v6** (Client-side routing with protected routes)
- **Lucide React** (Clean icons)

### Backend
- **Java 17 / 21+**
- **Spring Boot 3 (v3.3.5)**
- **Spring Web** (RESTful API controllers)
- **Spring Data JPA & Hibernate** (ORM & repository layers)
- **Spring Security & JJWT (0.12.5)** (Token-based authentication & BCrypt password hashing)
- **Jakarta Bean Validation** (Input validation)
- **Apache Maven** (Dependency & build management)

### Database
- **MySQL 8.0+**
- Fully compatible with **MySQL Workbench**

---

## 3. Key Features

1. **User Registration & Login:** Clean auth forms with client and server validation. Passwords hashed with BCrypt.
2. **Student Dashboard:**
   - **Total Tasks Count**
   - **Completed Tasks Count**
   - **Pending Tasks Count**
   - **High Priority Tasks Count**
   - **Semester Completion Rate Progress Bar**
   - **Category Distribution Overview**
   - **Upcoming Deadlines List**
3. **Task Operations (CRUD):**
   - Create new task with title, description, category, priority, and due date.
   - View all tasks with card-based responsive layout.
   - Edit existing task details.
   - Delete tasks with confirmation dialog.
   - One-click toggle between Pending and Completed status.
4. **Categories:**
   - Study (Exam & reading preparation)
   - Assignment (Homework & lab work)
   - Project (Capstone & team projects)
   - Personal (Extracurricular & career tasks)
5. **Priority Levels:** High, Medium, Low.
6. **Search & Filter:**
   - Real-time keyword search across title and description.
   - Filter by Category and Priority.
   - Filter by status tabs (All, Pending, Completed).
   - Sort by Due Date, Priority, Title, or Created Date.
7. **Feedback & Alerts:** Toast notifications for success, warning, and error events.
8. **Responsive Layout:** Works smoothly on desktop, laptop, and mobile devices with collapsible navigation.

---

## 4. Layered Architecture

StudyFlow follows standard enterprise software design patterns:

```
[ React 18 Frontend ] (http://localhost:5173)
       │
       │ HTTP / JSON with Bearer JWT
       ▼
[ Controller Layer ]   (AuthController, TaskController)
       │
[ Security Layer ]     (JwtAuthenticationFilter, UserPrincipal)
       │
[ Service Layer ]      (AuthService, TaskService)
       │
[ Repository Layer ]   (UserRepository, TaskRepository)
       │
[ Hibernate / JPA ]    (MySQL Dialect & Hikari Connection Pool)
       │
[ MySQL 8 Database ]   (studyflow_db: users, tasks)
```

---

## 5. Project Folder Structure

```
StudyFlow/
├── backend/
│   ├── pom.xml
│   └── src/
│       ├── main/
│       │   ├── java/com/studyflow/
│       │   │   ├── StudyFlowApplication.java
│       │   │   ├── config/          # SecurityConfig, CorsConfig
│       │   │   ├── controller/      # AuthController, TaskController
│       │   │   ├── dto/             # Request & Response Data Transfer Objects
│       │   │   ├── entity/          # User, Task, and Enums (Category, Priority, TaskStatus)
│       │   │   ├── exception/       # Custom exceptions & GlobalExceptionHandler
│       │   │   ├── repository/      # UserRepository, TaskRepository
│       │   │   ├── security/        # JwtTokenProvider, CustomUserDetailsService
│       │   │   └── service/         # AuthService, TaskService & implementations
│       │   └── resources/
│       │       └── application.properties
│       └── test/java/com/studyflow/
│           └── StudyFlowApplicationTests.java
├── frontend/
│   ├── package.json
│   ├── vite.config.js
│   ├── index.html
│   └── src/
│       ├── App.jsx
│       ├── index.css
│       ├── main.jsx
│       ├── components/              # Navbar, Sidebar, StatCard, TaskCard, TaskModal, Toast, Filter
│       ├── pages/                   # Login, Register, Dashboard, TasksPage
│       └── services/                # api.js (Axios), authService.js, taskService.js
├── database/
│   ├── schema.sql                   # MySQL database and table creation script
│   └── data.sql                     # Demo users and seed tasks script
├── screenshots/
│   └── README.md                    # Visual presentation walkthrough
├── README.md
└── PROJECT_DOCUMENTATION.md
```

---

## 6. Database Setup

1. Open your MySQL terminal or **MySQL Workbench**.
2. Connect to your local MySQL instance (default: `localhost:3306`).
3. Execute the schema script:
   ```sql
   source StudyFlow/database/schema.sql;
   ```
4. (Optional) Populate seed demo data:
   ```sql
   source StudyFlow/database/data.sql;
   ```

### Database Credentials Configured
In `StudyFlow/backend/src/main/resources/application.properties`:
```properties
spring.datasource.url=jdbc:mysql://localhost:3306/studyflow_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true
spring.datasource.username=root
spring.datasource.password=root
```
*(If your local MySQL root password differs, update the `spring.datasource.password` value accordingly).*

---

## 🔍 How to View Records in MySQL Workbench

You can visually inspect the actual database records stored by StudyFlow:

1. **Launch MySQL Workbench** on your machine.
2. Click your local connection (typically **`Local instance MySQL80`** on port `3306`).
3. Open a **New SQL Query Tab** (`Ctrl + T`).
4. Execute any of the following queries:

```sql
-- 1. Switch to StudyFlow Database
USE studyflow_db;

-- 2. View all registered students with BCrypt encrypted passwords
SELECT id, name, email, created_at FROM users;

-- 3. View all student tasks with categories, priorities and due dates
SELECT id, title, category, priority, status, due_date, user_id FROM tasks;

-- 4. View Relational Join: Student Names with their specific Tasks
SELECT 
    u.name AS student_name, 
    u.email, 
    t.title AS task_title, 
    t.category, 
    t.priority, 
    t.status, 
    t.due_date
FROM users u
JOIN tasks t ON u.id = t.user_id
ORDER BY u.name, t.due_date ASC;

-- 5. Count tasks grouped by Category
SELECT category, COUNT(*) AS total_count FROM tasks GROUP BY category;

-- 6. Count tasks grouped by Priority
SELECT priority, COUNT(*) AS total_count FROM tasks GROUP BY priority;
```

---

## 7. How to Run the Project

### Step 1: Start MySQL Database
Ensure the MySQL service is running on port 3306.

### Step 2: Start Spring Boot Backend
Open a terminal in `StudyFlow/backend`:
```bash
cd StudyFlow/backend
mvn clean spring-boot:run
```
The backend starts at: **`http://localhost:8080`**

### Step 3: Start React Frontend
Open another terminal in `StudyFlow/frontend`:
```bash
cd StudyFlow/frontend
npm install
npm run dev
```
The frontend is available at: **`http://localhost:5173`**

---

## 8. Demo Login Credentials

You can use the following accounts pre-seeded in `data.sql`, or register a new student account:

| Name | Email | Password | Role |
| :--- | :--- | :--- | :--- |
| **Alex Johnson** | `alex@student.edu` | `password123` | Student (6 sample tasks) |
| **Sarah Williams** | `sarah@student.edu` | `password123` | Student (2 sample tasks) |
| **Demo Student** | `demo.student@university.edu` | `password123` | Student |

*(In the login page, you can also click the handy **"Fill Demo Login"** button).*

---

## 9. REST API Reference

All protected endpoints require the header `Authorization: Bearer <token>`.

### Authentication Endpoints
| Method | Endpoint | Description | Auth Required |
| :--- | :--- | :--- | :--- |
| `POST` | `/api/auth/register` | Register a new student | No |
| `POST` | `/api/auth/login` | Login and receive JWT | No |
| `GET` | `/api/auth/me` | Fetch authenticated student profile | Yes |

### Task Endpoints
| Method | Endpoint | Description | Auth Required |
| :--- | :--- | :--- | :--- |
| `GET` | `/api/tasks` | Get student tasks (supports search, category, priority, status, sort) | Yes |
| `GET` | `/api/tasks/{id}` | Get single task by ID | Yes |
| `POST` | `/api/tasks` | Create a new task | Yes |
| `PUT` | `/api/tasks/{id}` | Update existing task | Yes |
| `PATCH` | `/api/tasks/{id}/status` | Toggle or update task completion status | Yes |
| `DELETE` | `/api/tasks/{id}` | Delete a task | Yes |
| `GET` | `/api/tasks/stats` | Get dashboard summary metrics and counts | Yes |

---

## 10. Authentication Architecture & Security Limitations

StudyFlow uses standard JWT (JSON Web Token) authentication with BCrypt password hashing.
For an academic/internship demonstration, this approach is straightforward and eliminates session server-side storage.

### Security Limitations in Demo Setup:
1. **Token Invalidation on Logout:** In this demo, logout is handled client-side by deleting the JWT token from `localStorage`. In enterprise banking/production environments, a server-side token blacklist (e.g., using Redis) or refresh token rotation should be implemented.
2. **Storage in LocalStorage:** Storing tokens in `localStorage` is convenient for student demos, but in production, `HttpOnly` Secure cookies are recommended to prevent Cross-Site Scripting (XSS) access.
3. **JWT Secret in Properties:** In this demo, the JWT secret is stored in `application.properties`. Production applications should supply secrets via environment variables or secret vaults (e.g., AWS Secrets Manager, HashiCorp Vault).

---

## 11. Common Errors and Solutions

1. **MySQL Connection Error: `Access denied for user 'root'@'localhost'`**
   - *Fix:* Ensure the password in `backend/src/main/resources/application.properties` matches your local MySQL root password.
2. **Port 8080 or 5173 Already in Use:**
   - *Fix:* Stop the conflicting process or change `server.port` in `application.properties` and update `API_BASE_URL` in `frontend/src/services/api.js`.
3. **CORS Error:**
   - *Fix:* CORS is pre-configured in `CorsConfig.java` to allow `http://localhost:5173`. Ensure requests originate from this origin.
