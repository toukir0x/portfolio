<?php
// backend/api/skills.php
// GET /api/skills.php  – returns skills grouped by category

require_once __DIR__ . '/../middleware/cors.php';
require_once __DIR__ . '/../config/database.php';

if ($_SERVER['REQUEST_METHOD'] !== 'GET') {
    respondError('Method not allowed', 405);
}

$db = getDB();

$categories = $db
    ->query("SELECT * FROM skill_categories ORDER BY sort_order")
    ->fetchAll();

$skills = $db
    ->query("SELECT * FROM skills ORDER BY category_id, sort_order")
    ->fetchAll();

// Group skills under their category
$grouped = [];
foreach ($categories as $cat) {
    $cat['skills'] = array_values(array_filter($skills, fn($s) => $s['category_id'] == $cat['id']));
    $grouped[] = $cat;
}

respond($grouped);
