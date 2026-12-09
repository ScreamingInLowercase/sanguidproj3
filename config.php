<?php
declare(strict_types=1);

/*
 * Database Configuration (config.php)
 * Connects to equipment_db using PDO with prepared statements enabled.
 */
$host = '127.0.0.1';
$dbname = 'equipment_db';
$username = 'root';
$password = '';

try {
    $pdo = new PDO(
        "mysql:host={$host};dbname={$dbname};charset=utf8mb4",
        $username,
        $password,
        [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
            PDO::ATTR_EMULATE_PREPARES => false,
        ]
    );
} catch (PDOException $e) {
    http_response_code(500);
    exit('Database connection failed. Please import database.sql for equipment_db and verify MySQL is running.');
}