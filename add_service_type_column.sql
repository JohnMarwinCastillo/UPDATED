-- Migration script to add service_type column to srf_tbl and update ticket status enum
-- Run this script if you have an existing database

USE hrsystem1_db;

-- Add service_type column to srf_tbl if it doesn't exist
ALTER TABLE srf_tbl 
ADD COLUMN service_type VARCHAR(100) DEFAULT NULL 
AFTER receiver_id;

-- Add assignment columns to srf_tbl
ALTER TABLE srf_tbl 
ADD COLUMN assigned_to VARCHAR(100) DEFAULT NULL 
AFTER receiver_id;

ALTER TABLE srf_tbl 
ADD COLUMN assigned_to_id INT(10) DEFAULT NULL 
AFTER assigned_to;

ALTER TABLE srf_tbl 
ADD COLUMN date_assigned DATETIME DEFAULT NULL 
AFTER date_created;

-- Update status enum to include 'assigned' status
ALTER TABLE srf_tbl 
MODIFY COLUMN status ENUM('received','assigned','in_progress','completed') DEFAULT 'received';

-- Update tickets_tbl status enum to include 'completed' status
ALTER TABLE tickets_tbl 
MODIFY COLUMN status ENUM('pending','approved','rejected','processed','completed') DEFAULT 'pending';

-- Verify the changes
DESCRIBE srf_tbl;
DESCRIBE tickets_tbl;