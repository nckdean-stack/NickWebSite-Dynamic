-- initialization script for MySQL docker container
CREATE DATABASE IF NOT EXISTS nickdb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER IF NOT EXISTS 'nickuser'@'%' IDENTIFIED BY 'nickpass';
GRANT ALL PRIVILEGES ON nickdb.* TO 'nickuser'@'%';
FLUSH PRIVILEGES;
