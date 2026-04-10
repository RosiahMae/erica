<?php
// api_fetch_emails.php
// The React frontend will call this file to get the emails for a specific buyer.

header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *'); // Allows your frontend to talk to this API

require 'db_connect.php'; // Include the database connection

// Get the email from the URL parameter (e.g., api_fetch_emails.php?email=buyer@lacyk.com)
$email = $_GET['email'] ?? null;

if (!$email) {
    echo json_encode(['success' => false, 'message' => 'Please provide an email address.']);
    exit;
}

try {
    // 1. Check if this email is registered in the system and get expiration date
    $stmt = $pdo->prepare("SELECT access_expires_at FROM assigned_emails WHERE email_address = ?");
    $stmt->execute([$email]);
    $assigned = $stmt->fetch();

    if (!$assigned) {
        echo json_encode(['success' => false, 'message' => 'Email not found in our system.']);
        exit;
    }

    $expiresAt = new DateTime($assigned['access_expires_at']);
    $now = new DateTime();

    // 2. Check if the timer has expired
    if ($now > $expiresAt) {
        echo json_encode(['success' => false, 'message' => 'Access to this email has expired.']);
        exit;
    }

    // Calculate remaining time for the React frontend
    $diff = $now->diff($expiresAt);
    $remainingTime = [
        'days' => $diff->d,
        'hours' => $diff->h,
        'minutes' => $diff->i,
        'seconds' => $diff->s
    ];

// Find this block and update the SELECT line:
    $stmt = $pdo->prepare("
        SELECT id, sender_name AS sender, subject, snippet, otp_code AS otp, received_date AS date, is_claimed 
        FROM fetched_emails 
        WHERE recipient_email = ? 
        ORDER BY received_date DESC 
        LIMIT 5
    ");
    $stmt->execute([$email]);
    $emails = $stmt->fetchAll();

    // 4. Return the successful JSON response
    echo json_encode([
        'success' => true,
        'email' => $email,
        'remaining_time' => $remainingTime,
        'emails' => $emails
    ]);

} catch (Exception $e) {
    echo json_encode(['success' => false, 'message' => 'Server error: ' . $e->getMessage()]);
}
?>