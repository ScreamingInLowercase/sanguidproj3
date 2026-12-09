CREATE DATABASE IF NOT EXISTS `equipment_db`
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE `equipment_db`;

CREATE TABLE IF NOT EXISTS `equipment` (
    id INT AUTO_INCREMENT PRIMARY KEY,
    equipment_name VARCHAR(150) NOT NULL,
    brand VARCHAR(100) NOT NULL,
    storage_location VARCHAR(50) NOT NULL,
    quantity INT NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO equipment (equipment_name, brand, storage_location, quantity) VALUES
('Drawing Tablet Pro 13', 'Wacom', 'Atelier Cabinet A1', 6),
('Dual-Band Lab Router', 'TP-Link', 'IT Lab Rack B2', 4),
('Portable Projector HD', 'Epson', 'Media Shelf C3', 3),
('Mechanical Keyboard Kit', 'Keychron', 'IT Lab Drawer A4', 8);
