<?php
// backend/config/database.php
// ─────────────────────────────────────────────
//  Database connection (PDO)
//  Edit credentials to match your server setup
// ─────────────────────────────────────────────

// define('DB_HOST', 'localhost');
// define('DB_NAME', 'portfolio_db');
// define('DB_USER', 'root');       // ← change to your MySQL user
// define('DB_PASS', 'clear');           // ← change to your MySQL password
// define('DB_CHARSET', 'utf8mb4');
define('DB_HOST', 'sql100.infinityfree.com');
define('DB_NAME', 'if0_41761984_portfolio');
define('DB_USER', 'if0_41761984');     
define('DB_PASS', 'Toukir877');         
define('DB_CHARSET', 'utf8mb4');

function getDB(): PDO {
    static $pdo = null;
    if ($pdo === null) {
        $dsn = "mysql:host=" . DB_HOST . ";dbname=" . DB_NAME . ";charset=" . DB_CHARSET;
        $opts = [
            PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
            PDO::ATTR_EMULATE_PREPARES   => false,
        ];
        try {
            $pdo = new PDO($dsn, DB_USER, DB_PASS, $opts);
        } catch (PDOException $e) {
            http_response_code(500);
            echo json_encode(['error' => 'Database connection failed.']);
            exit;
        }
    }
    return $pdo;
}
