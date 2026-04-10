<?php
// api_claim_otp.php
// Marks a specific OTP as "claimed/used" in the database

header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *'); 
require 'db_connect.php';

$email_id = $_GET['id'] ?? null;

if (!$email_id) {
    echo json_encode(['success' => false, 'message' => 'No ID provided.']);
    exit;
}

try {
    // Update the database to mark this email as claimed
    $stmt = $pdo->prepare("UPDATE fetched_emails SET is_claimed = TRUE WHERE id = ?");
    $stmt->execute([$email_id]);

    echo json_encode(['success' => true]);
} catch (Exception $e) {
    echo json_encode(['success' => false, 'message' => $e->getMessage()]);
}
?>