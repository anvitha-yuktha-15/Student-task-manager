-- ========================================================
-- StudyFlow - Student Task Management System
-- Seed Data Script
-- ========================================================

USE `studyflow_db`;

-- Default password for all seed accounts is: password123
-- Verified Spring Boot BCrypt Hash:
-- $2a$10$k3kFVnnaowbewqgeqVHHlOGXgGRlx5GqDVMxynKSYdYhts6Asq822

INSERT INTO `users` (`id`, `name`, `email`, `password`, `created_at`) VALUES
(2, 'Alex Johnson', 'alex@student.edu', '$2a$10$k3kFVnnaowbewqgeqVHHlOGXgGRlx5GqDVMxynKSYdYhts6Asq822', NOW()),
(3, 'Sarah Williams', 'sarah@student.edu', '$2a$10$k3kFVnnaowbewqgeqVHHlOGXgGRlx5GqDVMxynKSYdYhts6Asq822', NOW())
ON DUPLICATE KEY UPDATE `email` = `email`;

-- Seed Tasks for Alex (user_id = 2)
INSERT INTO `tasks` (`title`, `description`, `category`, `priority`, `status`, `due_date`, `user_id`, `created_at`) VALUES
('Complete Spring Boot REST API Assignment', 'Implement CRUD endpoints with Spring Data JPA and test using Postman.', 'ASSIGNMENT', 'HIGH', 'PENDING', DATE_ADD(CURRENT_DATE(), INTERVAL 2 DAY), 2, NOW()),
('Study Data Structures - Binary Trees', 'Review Tree traversal algorithms (Inorder, Preorder, Postorder) and AVL rotations.', 'STUDY', 'HIGH', 'COMPLETED', DATE_SUB(CURRENT_DATE(), INTERVAL 1 DAY), 2, NOW()),
('Final Semester Project Architecture Document', 'Design architectural diagram, UML sequence diagrams and database schema for review.', 'PROJECT', 'MEDIUM', 'PENDING', DATE_ADD(CURRENT_DATE(), INTERVAL 5 DAY), 2, NOW()),
('Prepare Resume for Campus Placements', 'Update technical skills section, full-stack projects, and GitHub links.', 'PERSONAL', 'LOW', 'PENDING', DATE_ADD(CURRENT_DATE(), INTERVAL 7 DAY), 2, NOW()),
('Read Operating Systems Chapter 5 - CPU Scheduling', 'Study FCFS, Round Robin, SJF and Multilevel Queue scheduling algorithms.', 'STUDY', 'MEDIUM', 'COMPLETED', DATE_SUB(CURRENT_DATE(), INTERVAL 2 DAY), 2, NOW()),
('Build React Dashboard UI Components', 'Implement responsive sidebar, stats overview cards, and task modal dialog.', 'PROJECT', 'HIGH', 'PENDING', DATE_ADD(CURRENT_DATE(), INTERVAL 3 DAY), 2, NOW())
ON DUPLICATE KEY UPDATE `id` = `id`;

-- Seed Tasks for Sarah (user_id = 3)
INSERT INTO `tasks` (`title`, `description`, `category`, `priority`, `status`, `due_date`, `user_id`, `created_at`) VALUES
('Database Normalization Exercise', 'Solve 1NF, 2NF, 3NF and BCNF normalization practice problems.', 'ASSIGNMENT', 'HIGH', 'PENDING', DATE_ADD(CURRENT_DATE(), INTERVAL 1 DAY), 3, NOW()),
('Attend Machine Learning Seminar', 'Online webinar on Transformer architectures and attention mechanisms.', 'PERSONAL', 'LOW', 'COMPLETED', DATE_SUB(CURRENT_DATE(), INTERVAL 3 DAY), 3, NOW())
ON DUPLICATE KEY UPDATE `id` = `id`;
