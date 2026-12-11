-- ========================================================
-- StudyFlow - Student Task Management System
-- Database Schema Script
-- MySQL 8.0+ Compatible
-- ========================================================

CREATE DATABASE IF NOT EXISTS `studyflow_db` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE `studyflow_db`;

-- Drop tables in reverse order of foreign key dependency if re-creating
DROP TABLE IF EXISTS `tasks`;
DROP TABLE IF EXISTS `users`;

-- 1. Users Table
CREATE TABLE `users` (
    `id` BIGINT AUTO_INCREMENT PRIMARY KEY,
    `name` VARCHAR(100) NOT NULL,
    `email` VARCHAR(100) NOT NULL UNIQUE,
    `password` VARCHAR(255) NOT NULL,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 2. Tasks Table
CREATE TABLE `tasks` (
    `id` BIGINT AUTO_INCREMENT PRIMARY KEY,
    `title` VARCHAR(200) NOT NULL,
    `description` TEXT,
    `category` VARCHAR(50) NOT NULL, -- STUDY, ASSIGNMENT, PROJECT, PERSONAL
    `priority` VARCHAR(20) NOT NULL,  -- HIGH, MEDIUM, LOW
    `status` VARCHAR(20) NOT NULL DEFAULT 'PENDING', -- PENDING, COMPLETED
    `due_date` DATE NOT NULL,
    `user_id` BIGINT NOT NULL,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT `fk_tasks_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Indexes for performance on frequently queried columns
CREATE INDEX `idx_tasks_user_id` ON `tasks`(`user_id`);
CREATE INDEX `idx_tasks_status` ON `tasks`(`status`);
CREATE INDEX `idx_tasks_category` ON `tasks`(`category`);
CREATE INDEX `idx_tasks_priority` ON `tasks`(`priority`);
CREATE INDEX `idx_tasks_due_date` ON `tasks`(`due_date`);
