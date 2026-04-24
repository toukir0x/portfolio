<?php
// backend/api/analytics.php
// POST /api/analytics.php  – record a page view (privacy-safe, hashed IP)
// GET  /api/analytics.php  – get view counts per page

require_once __DIR__ . '/../middleware/cors.php';
require_once __DIR__ . '/../config/database.php';

$db = getDB();

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $body = getBody();
    $page = sanitize($body['page'] ?? 'home');

    // Hash IP for privacy — not reversible
    $ip   = $_SERVER['REMOTE_ADDR'] ?? '0.0.0.0';
    $hash = hash('sha256', $ip . date('Y-m-d')); // resets daily

    $stmt = $db->prepare(
        "INSERT INTO page_views (page, ip_hash) VALUES (?, ?)"
    );
    $stmt->execute([$page, $hash]);

    respond(['tracked' => true]);

} elseif ($_SERVER['REQUEST_METHOD'] === 'GET') {
    $rows = $db->query(
        "SELECT page, COUNT(*) AS views FROM page_views GROUP BY page ORDER BY views DESC"
    )->fetchAll();
    respond($rows);

} else {
    respondError('Method not allowed', 405);
}
