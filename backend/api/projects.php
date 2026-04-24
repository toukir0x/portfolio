<?php
// backend/api/projects.php
// GET /api/projects.php           – all projects
// GET /api/projects.php?featured=1 – featured only

require_once __DIR__ . '/../middleware/cors.php';
require_once __DIR__ . '/../config/database.php';

if ($_SERVER['REQUEST_METHOD'] !== 'GET') {
    respondError('Method not allowed', 405);
}

$db = getDB();
$featuredOnly = isset($_GET['featured']) && $_GET['featured'] == '1';

$sql  = "SELECT * FROM projects";
$sql .= $featuredOnly ? " WHERE featured = 1" : "";
$sql .= " ORDER BY sort_order";

$projects = $db->query($sql)->fetchAll();

// Attach tags to each project
$tagStmt = $db->query("SELECT * FROM project_tags");
$allTags = $tagStmt->fetchAll();

foreach ($projects as &$project) {
    $project['tags'] = array_column(
        array_filter($allTags, fn($t) => $t['project_id'] == $project['id']),
        'tag'
    );
}
unset($project);

respond($projects);
