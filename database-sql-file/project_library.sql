-- phpMyAdmin SQL Dump
-- version 5.2.1
-- Server version: 8.3.0
-- PHP Version: 8.2.18

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

SET NAMES utf8mb4;

CREATE DATABASE IF NOT EXISTS `project_library`;
USE `project_library`;

-- =====================
-- ADMIN TABLE
-- =====================

DROP TABLE IF EXISTS `admin`;
CREATE TABLE `admin` (
  `admin_id` INT NOT NULL AUTO_INCREMENT,
  `firstname` VARCHAR(100) NOT NULL,
  `middlename` VARCHAR(100) DEFAULT NULL,
  `lastname` VARCHAR(100) NOT NULL,
  `adhaar_id` VARCHAR(12) DEFAULT NULL,
  `email_id` VARCHAR(100) DEFAULT NULL,
  `contact` VARCHAR(15) DEFAULT NULL,
  `username` VARCHAR(100) NOT NULL,
  `password` VARCHAR(255) NOT NULL,
  `confirm_password` VARCHAR(255) NOT NULL,
  `admin_image` VARCHAR(255) DEFAULT NULL,
  `admin_type` VARCHAR(20) DEFAULT 'Admin',
  `admin_added` DATETIME NOT NULL,
  PRIMARY KEY (`admin_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `admin` VALUES
(1,'John','A.','Doe','123456789012','johndoe@example.com','9876543210','admin','admin123','admin123','avatar.jpg','Admin','2023-10-26 10:00:00'),
(2,'Jane','B.','Smith','210987654321','janesmith@example.com','9876543211','jane.librarian','librarian123','librarian123','user.png','Librarian','2023-10-26 10:05:00');

-- =====================
-- ALLOWED BOOK
-- =====================

DROP TABLE IF EXISTS `allowed_book`;
CREATE TABLE `allowed_book` (
  `allowed_book_id` INT NOT NULL AUTO_INCREMENT,
  `qntty_books` INT NOT NULL,
  PRIMARY KEY (`allowed_book_id`)
);

INSERT INTO `allowed_book` VALUES (1,3);

-- =====================
-- ALLOWED DAYS
-- =====================

DROP TABLE IF EXISTS `allowed_days`;
CREATE TABLE `allowed_days` (
  `allowed_days_id` INT NOT NULL AUTO_INCREMENT,
  `no_of_days` INT NOT NULL,
  PRIMARY KEY (`allowed_days_id`)
);

INSERT INTO `allowed_days` VALUES (1,7);

-- =====================
-- BARCODE
-- =====================

DROP TABLE IF EXISTS `barcode`;
CREATE TABLE `barcode` (
  `barcode_id` INT NOT NULL AUTO_INCREMENT,
  `pre_barcode` VARCHAR(20),
  `mid_barcode` INT,
  `suf_barcode` VARCHAR(20),
  PRIMARY KEY (`barcode_id`)
);

INSERT INTO `barcode` VALUES
(1,'KIT',1000,'VNS'),
(2,'KIT',1001,'VNS'),
(3,'KIT',1002,'VNS'),
(4,'KIT',1003,'VNS'),
(5,'KIT',1004,'VNS');

-- =====================
-- BOOK
-- =====================

DROP TABLE IF EXISTS `book`;
CREATE TABLE `book` (
  `book_id` INT NOT NULL AUTO_INCREMENT,
  `book_title` VARCHAR(255) NOT NULL,
  `category` VARCHAR(100),
  `author` VARCHAR(255),
  `author_2` VARCHAR(255),
  `author_3` VARCHAR(255),
  `author_4` VARCHAR(255),
  `author_5` VARCHAR(255),
  `book_pub` VARCHAR(255),
  `publisher_name` VARCHAR(255),
  `isbn` VARCHAR(50),
  `copyright_year` VARCHAR(10),
  `status` VARCHAR(20),
  `book_barcode` VARCHAR(100) NOT NULL,
  `book_image` VARCHAR(255),
  `date_added` DATETIME NOT NULL,
  `remarks` VARCHAR(100),
  PRIMARY KEY (`book_id`)
);

-- =====================
-- USER
-- =====================

DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `user_id` INT NOT NULL AUTO_INCREMENT,
  `roll_number` VARCHAR(50) NOT NULL,
  `firstname` VARCHAR(100) NOT NULL,
  `middlename` VARCHAR(100),
  `lastname` VARCHAR(100) NOT NULL,
  `contact` VARCHAR(15),
  `gender` VARCHAR(10),
  `address` TEXT,
  `type` VARCHAR(20),
  `branch` VARCHAR(50),
  `user_added` DATETIME NOT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE (`roll_number`),
  UNIQUE (`contact`)
);

-- =====================
-- BORROW BOOK
-- =====================

DROP TABLE IF EXISTS `borrow_book`;
CREATE TABLE `borrow_book` (
  `borrow_book_id` INT NOT NULL AUTO_INCREMENT,
  `user_id` INT NOT NULL,
  `book_id` INT NOT NULL,
  `date_borrowed` DATETIME NOT NULL,
  `due_date` DATETIME NOT NULL,
  `date_returned` DATETIME DEFAULT NULL,
  `borrowed_status` VARCHAR(20),
  `book_penalty` VARCHAR(100),
  PRIMARY KEY (`borrow_book_id`),
  FOREIGN KEY (`user_id`) REFERENCES `user`(`user_id`),
  FOREIGN KEY (`book_id`) REFERENCES `book`(`book_id`)
);

-- =====================
-- RETURN BOOK
-- =====================

DROP TABLE IF EXISTS `return_book`;
CREATE TABLE `return_book` (
  `return_book_id` INT NOT NULL AUTO_INCREMENT,
  `user_id` INT NOT NULL,
  `book_id` INT NOT NULL,
  `date_borrowed` DATETIME NOT NULL,
  `due_date` DATETIME NOT NULL,
  `date_returned` DATETIME NOT NULL,
  `book_penalty` VARCHAR(100),
  PRIMARY KEY (`return_book_id`)
);

-- =====================
-- PENALTY
-- =====================

DROP TABLE IF EXISTS `penalty`;
CREATE TABLE `penalty` (
  `penalty_id` INT NOT NULL AUTO_INCREMENT,
  `penalty_amount` DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (`penalty_id`)
);

INSERT INTO `penalty` VALUES (1,5.00);

-- =====================
-- REPORT
-- =====================

DROP TABLE IF EXISTS `report`;
CREATE TABLE `report` (
  `report_id` INT NOT NULL AUTO_INCREMENT,
  `book_id` INT NOT NULL,
  `user_id` INT NOT NULL,
  `admin_name` VARCHAR(255),
  `detail_action` VARCHAR(100),
  `date_transaction` DATETIME NOT NULL,
  PRIMARY KEY (`report_id`)
);

-- =====================
-- USER LOG
-- =====================

DROP TABLE IF EXISTS `user_log`;
CREATE TABLE `user_log` (
  `user_log_id` INT NOT NULL AUTO_INCREMENT,
  `firstname` VARCHAR(100),
  `middlename` VARCHAR(100),
  `lastname` VARCHAR(100),
  `admin_type` VARCHAR(20),
  `date_log` DATETIME NOT NULL,
  PRIMARY KEY (`user_log_id`)
);

COMMIT;
