# Project Documentation: StudyFlow – Student Task Management System

---

## 1. Abstract

In academic environments, students frequently juggle assignments, group projects, exam preparations, and extracurricular commitments across multiple disciplines. Without a unified organizational system, deadline tracking becomes disorganized, leading to missed submissions, uneven workload distribution, and heightened academic stress.

**StudyFlow – Student Task Management System** is a full-stack web application developed using **React.js**, **Spring Boot 3**, and **MySQL 8.0**. It offers students a single digital hub to manage deadlines, categorize academic responsibilities, prioritize high-impact deliverables, and monitor semester progress through real-time metrics. Incorporating secure user authentication via BCrypt and JWT, responsive dashboard analytics, and relational data integrity, StudyFlow bridges modern software engineering practices with daily academic productivity.

---

## 2. Introduction

Modern university curricula demand agility, collaboration, and consistent time management. Traditional methods of academic tracking—such as paper planners, handwritten notes, or disparate smartphone calendar reminders—often lack context, categorization, and progress analytics.

StudyFlow provides a modern, cloud-ready solution tailored specifically to the student workflow. By decomposing coursework into categorized and prioritized tasks with clear due dates, students gain full visibility over their immediate priorities and long-term milestones.

---

## 3. Problem Statement

Students in higher education encounter several systemic hurdles when managing coursework:
1. **Scattered Information:** Deadlines are dispersed across syllabus PDFs, university portals, messaging groups, and physical whiteboards.
2. **Lack of Priority Visibility:** High-stakes project submissions and minor daily reading assignments are frequently conflated, resulting in poor prioritization.
3. **Absence of Feedback Loops:** Without visual indicators of progress, students experience cognitive overload and struggle to assess how much work has been accomplished versus what remains.
4. **Data Insecurity in Ad-Hoc Solutions:** Simple spreadsheet or local-storage applications fail to provide individual user accounts, leaving tasks vulnerable to accidental deletion or cross-user mixing.

---

## 4. Objectives

- **Develop a Unified Full-Stack Application:** Implement a React frontend and Spring Boot backend connected to a MySQL database.
- **Ensure Role & User Isolation:** Guarantee that registered students can only view, create, edit, or delete their personal tasks.
- **Facilitate Categorization & Prioritization:** Categorize tasks under Study, Assignment, Project, and Personal, with High, Medium, and Low priorities.
- **Deliver Real-Time Dashboard Analytics:** Calculate total, pending, and completed tasks alongside semester completion rates.
- **Provide Responsive User Experience:** Deliver an intuitive, modern user interface suitable for laptop and mobile viewing.

---

## 5. Existing System vs. Proposed System

### 5.1 Existing System
- **Manual Trackers:** Paper notebooks and sticky notes are easily misplaced and offer no automated status summaries.
- **Generic To-Do Lists:** Applications like Google Keep or basic sticky note apps lack student-centric attributes such as academic categories, course associations, or deadline sorting.
- **Local Storage Web Apps:** Academic demo projects often rely on browser `localStorage`, losing all data when cache is cleared and preventing multi-device access.

### 5.2 Proposed System (StudyFlow)
- **Centralized Cloud Database:** Employs MySQL 8.0 with relational foreign key constraints ensuring permanent persistence.
- **Student-Specific Categorization:** Pre-configured categories (Study, Assignment, Project, Personal) aligned with collegiate responsibilities.
- **Visual Analytics:** Metric summary cards, progress bars, and urgency badges.
- **Secure Architecture:** BCrypt password encryption, stateless JWT authorization, and defensive input validation.

---

## 6. System Architecture

StudyFlow implements a three-tier layered architecture:

```mermaid
graph TD
    subgraph Client Tier
        UI["React 18 SPA (Vite)"]
        Router["React Router v6"]
        Axios["Axios HTTP Client"]
    end

    subgraph Application Tier (Spring Boot 3)
        Controller["REST Controllers (AuthController, TaskController)"]
        Security["Spring Security (JWT Filter & BCrypt)"]
        Service["Service Layer (Business Logic)"]
        Repo["Data JPA Repositories"]
    end

    subgraph Data Tier (MySQL 8)
        DB[("MySQL Database: studyflow_db")]
        UsersTable["users Table"]
        TasksTable["tasks Table"]
    end

    UI --> Router
    Router --> Axios
    Axios -- "HTTP / JSON (Bearer Token)" --> Controller
    Controller --> Security
    Security --> Service
    Service --> Repo
    Repo -- "Hibernate ORM / JDBC" --> DB
    DB --> UsersTable
    DB --> TasksTable
```

---

## 7. Functional Modules

### 7.1 Authentication & Security Module
- **Registration:** Captures student name, unique email address, and password (minimum 6 characters).
- **Password Hashing:** Passwords are never stored in plain text; Spring Security's `BCryptPasswordEncoder` salts and hashes credentials.
- **Token Generation:** Upon successful authentication, a signed JWT token containing the user identity and subject claims is returned to the client.
- **Access Guarding:** `JwtAuthenticationFilter` intercepts incoming requests, validates token signatures, and sets the `SecurityContext`.

### 7.2 Dashboard Analytics Module
- Aggregates user-specific statistics directly through SQL index-backed queries:
  - Total tasks count
  - Completed tasks count
  - Pending tasks count
  - High priority tasks count
  - Percentage completion rate
  - Breakdown by category (Study, Assignment, Project, Personal)

### 7.3 Task Management Module
- **Create:** Adds tasks with title, description, category, priority, due date, and default `PENDING` status.
- **Read & Filter:** Retrieves tasks with dynamic filters for category, priority, status tabs (All, Pending, Completed), and live text search.
- **Update:** Edits task fields or toggles completion status via a dedicated patch operation.
- **Delete:** Removes task records with cascade verification to prevent orphaned entries.

---

## 8. Hardware and Software Requirements

### 8.1 Software Requirements
- **Operating System:** Windows 10/11, macOS, or Linux
- **Java Development Kit (JDK):** Version 17, 21, or newer
- **Build Tool:** Apache Maven 3.8+
- **Node.js Environment:** Node.js v18.0+ and npm v9.0+
- **Database Server:** MySQL Server 8.0+ / MySQL Workbench
- **Web Browser:** Google Chrome, Mozilla Firefox, Microsoft Edge, or Safari

### 8.2 Hardware Requirements
- **Processor:** Dual-Core 2.0 GHz or higher (Quad-Core recommended)
- **RAM:** Minimum 4 GB (8 GB recommended for concurrent backend and frontend execution)
- **Hard Disk Space:** Minimum 1 GB available storage for project files and database

---

## 9. Database Design

### 9.1 Entity Relationship Diagram

```mermaid
erDiagram
    USERS ||--o{ TASKS : owns
    USERS {
        BIGINT id PK "AUTO_INCREMENT"
        VARCHAR(100) name "NOT NULL"
        VARCHAR(100) email "UNIQUE, NOT NULL"
        VARCHAR(255) password "NOT NULL"
        TIMESTAMP created_at "DEFAULT CURRENT_TIMESTAMP"
    }
    TASKS {
        BIGINT id PK "AUTO_INCREMENT"
        VARCHAR(200) title "NOT NULL"
        TEXT description "NULLABLE"
        VARCHAR(50) category "NOT NULL"
        VARCHAR(20) priority "NOT NULL"
        VARCHAR(20) status "DEFAULT 'PENDING'"
        DATE due_date "NOT NULL"
        BIGINT user_id FK "NOT NULL"
        TIMESTAMP created_at "DEFAULT CURRENT_TIMESTAMP"
        TIMESTAMP updated_at "ON UPDATE CURRENT_TIMESTAMP"
    }
```

### 9.2 Table Descriptions

#### Table: `users`
| Column Name | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `id` | `BIGINT` | PRIMARY KEY, AUTO_INCREMENT | Unique identifier for each student |
| `name` | `VARCHAR(100)` | NOT NULL | Full name of the student |
| `email` | `VARCHAR(100)` | UNIQUE, NOT NULL | Student email (login username) |
| `password` | `VARCHAR(255)` | NOT NULL | BCrypt encrypted hash |
| `created_at` | `TIMESTAMP` | DEFAULT CURRENT_TIMESTAMP | Account creation timestamp |

#### Table: `tasks`
| Column Name | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `id` | `BIGINT` | PRIMARY KEY, AUTO_INCREMENT | Unique identifier for each task |
| `title` | `VARCHAR(200)` | NOT NULL | Summary / title of the assignment |
| `description`| `TEXT` | NULLABLE | Detailed instructions or notes |
| `category` | `VARCHAR(50)` | NOT NULL | STUDY, ASSIGNMENT, PROJECT, PERSONAL |
| `priority` | `VARCHAR(20)` | NOT NULL | HIGH, MEDIUM, LOW |
| `status` | `VARCHAR(20)` | NOT NULL, DEFAULT 'PENDING' | PENDING or COMPLETED |
| `due_date` | `DATE` | NOT NULL | Deadline date |
| `user_id` | `BIGINT` | FOREIGN KEY (users.id) | References owning student |
| `created_at` | `TIMESTAMP` | DEFAULT CURRENT_TIMESTAMP | Record creation timestamp |
| `updated_at` | `TIMESTAMP` | DEFAULT CURRENT_TIMESTAMP | Record modification timestamp |

---

## 10. Advantages of StudyFlow

1. **Clear Academic Focus:** Categorized specifically for student workflows rather than generic enterprise ticketing.
2. **True Full-Stack Separation:** Independent frontend SPA and REST API backend allows independent scaling and maintenance.
3. **Security by Default:** Passwords are cryptographic hashes, preventing data exposure even in database dumps.
4. **Relational Data Integrity:** Foreign key cascading rules guarantee that user deletions cleanly clean associated tasks.
5. **Zero Local Storage Vulnerability for Critical Data:** All business data resides in MySQL; `localStorage` holds only the short-lived session token.

---

## 11. Future Enhancements

- **Email / Push Notifications:** Automated reminders 24 hours prior to task due dates.
- **Collaborative Group Tasks:** Allowing multiple students to share and assign subtasks within a group project.
- **Calendar Grid View:** Monthly and weekly visual calendar integration.
- **File Attachments:** Uploading assignment PDFs and lecture slides directly to AWS S3 or Google Cloud Storage.
- **Dark Mode Support:** User preference toggle between light and dark themes.

---

## 12. Conclusion

StudyFlow fulfills all requirements of a complete, industry-grade Java Full Stack application. By marrying the reactive capabilities of React 18 with the robustness of Spring Boot 3 and MySQL 8.0, the system delivers an attractive, responsive, and reliable tool for student productivity. The architecture follows enterprise clean coding principles, making it an exemplary capstone and internship presentation project.
