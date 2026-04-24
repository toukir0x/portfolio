<?php
// backend/api/experience.php
// GET /api/experience.php         – all experience
// GET /api/experience.php?type=work|education|certification

require_once __DIR__ . '/../middleware/cors.php';
require_once __DIR__ . '/../config/database.php';

if ($_SERVER['REQUEST_METHOD'] !== 'GET') {
    respondError('Method not allowed', 405);
}

$db   = getDB();
$type = $_GET['type'] ?? null;
$allowed = ['work', 'education', 'certification'];

if ($type && !in_array($type, $allowed)) {
    respondError('Invalid type filter', 400);
}

if ($type) {
    $stmt = $db->prepare("SELECT * FROM experience WHERE type = ? ORDER BY sort_order");
    $stmt->execute([$type]);
} else {
    $stmt = $db->query("SELECT * FROM experience ORDER BY sort_order");
}

respond($stmt->fetchAll());
