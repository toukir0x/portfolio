<?php
// backend/api/profile.php
// GET /api/profile.php  – returns the portfolio owner's profile

require_once __DIR__ . '/../middleware/cors.php';
require_once __DIR__ . '/../config/database.php';

if ($_SERVER['REQUEST_METHOD'] !== 'GET') {
    respondError('Method not allowed', 405);
}

$db = getDB();
$profile = $db->query("SELECT * FROM profile ORDER BY id LIMIT 1")->fetch();

if (!$profile) {
    respondError('Profile not found', 404);
}

// Remove internal id from public response
unset($profile['id']);

respond($profile);
