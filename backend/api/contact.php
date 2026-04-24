<?php
// backend/api/contact.php
// POST /api/contact.php  – saves a contact message to DB

require_once __DIR__ . '/../middleware/cors.php';
require_once __DIR__ . '/../config/database.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    respondError('Method not allowed', 405);
}

$body = getBody();

// Validation
$required = ['name', 'email', 'message'];
foreach ($required as $field) {
    if (empty($body[$field])) {
        respondError("Field '$field' is required.", 422);
    }
}

$name    = sanitize($body['name']);
$email   = filter_var(trim($body['email']), FILTER_VALIDATE_EMAIL);
$subject = sanitize($body['subject'] ?? '');
$message = sanitize($body['message']);

if (!$email) {
    respondError('Invalid email address.', 422);
}
if (strlen($message) < 10) {
    respondError('Message must be at least 10 characters.', 422);
}

$db = getDB();
$stmt = $db->prepare(
    "INSERT INTO contact_messages (name, email, subject, message) VALUES (?, ?, ?, ?)"
);
$stmt->execute([$name, $email, $subject, $message]);

// Optional: Send email notification (uncomment and configure)
/*
mail(
    'toukirahmed876@gmail.com',
    "Portfolio Contact: $subject",
    "From: $name <$email>\n\n$message",
    "From: portfolio@yourdomain.com"
);
*/

respond(['message' => 'Your message has been sent successfully!'], 201);
