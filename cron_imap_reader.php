<?php
// cron_imap_reader.php
// Upgraded with a "Speed Limit" to prevent Timeout Errors on large inboxes

// 1. Tell PHP not to timeout (Safety Net)
set_time_limit(0); 

require 'db_connect.php';

// ==========================================
// 2. ARRAY OF EMAIL ACCOUNTS TO MONITOR
// ==========================================
$accounts = [
    [
        'mailbox'  => '{imap.gmail.com:993/imap/ssl}INBOX',
        'username' => 'lacykremur@gmail.com',
        'password' => 'jduvitpemcsrzvsg' 
    ],
    [
        'mailbox'  => '{imap.gmail.com:993/imap/ssl}INBOX',
        'username' => 'leseycreamsheinsheinakawnt@gmail.com',
        'password' => 'aseppzndgrmoydqf' 
    ]
];

echo "<h3>lacy.k - Multi-Mail Sync</h3>";

// ==========================================
// 3. LOOP THROUGH EACH ACCOUNT
// ==========================================
foreach ($accounts as $account) {
    echo "<h4>Checking Inbox: " . $account['username'] . "</h4>";
    
    $inbox = @imap_open($account['mailbox'], $account['username'], $account['password']);
    
    if (!$inbox) {
        echo "<span style='color:red;'>Cannot connect: " . imap_last_error() . "</span><br><hr>";
        continue; 
    }
    
    echo "Connected successfully! Searching for UNREAD emails...<br>";
    
    $emails = imap_search($inbox, 'UNSEEN');

    if ($emails) {
        rsort($emails); // Sort so the absolute newest emails are at the top

        // THE FIX: Slice the array so we ONLY process the top 20 newest emails!
        $emails_to_process = array_slice($emails, 0, 20);
        
        echo "<small>Found " . count($emails) . " unread emails. Processing the newest " . count($emails_to_process) . " to save time...</small><br>";

        foreach ($emails_to_process as $email_number) {
            $overview = imap_fetch_overview($inbox, $email_number, 0)[0];
            
            // Get the email body
            $message = imap_fetchbody($inbox, $email_number, 1);
            if(empty($message)) {
                 $message = imap_fetchbody($inbox, $email_number, 2); 
            }
            
            // Clean up the text
            $message = strip_tags($message);
            $message = quoted_printable_decode($message);
            
            $subject = isset($overview->subject) ? decode_imap_text($overview->subject) : '(No Subject)';
            $sender = isset($overview->from) ? decode_imap_text($overview->from) : 'Unknown Sender';
            $to = isset($overview->to) ? $overview->to : '';
            $date = date('Y-m-d H:i:s', strtotime($overview->date));

            // Extract the recipient email cleanly
            preg_match('/[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}/', $to, $to_match);
            $recipient_email = $to_match[0] ?? '';

            if (empty($recipient_email)) continue;

            // Check if recipient is a registered buyer in the database
            $stmt = $pdo->prepare("SELECT id FROM assigned_emails WHERE email_address = ?");
            $stmt->execute([$recipient_email]);
            if (!$stmt->fetch()) {
                continue; 
            }

            // Smart OTP Extraction 
            $otp = null;
            if (preg_match('/\b\d{6}\b/', $message, $otp_match)) {
                $otp = $otp_match[0];
            } elseif (preg_match('/\b\d{4}\b/', $message, $otp_match)) {
                $otp = $otp_match[0];
            }

            $snippet = substr(trim(preg_replace('/\s+/', ' ', $message)), 0, 100) . '...';

            // Save to Database 
            $check = $pdo->prepare("SELECT id FROM fetched_emails WHERE recipient_email = ? AND subject = ? AND received_date = ?");
            $check->execute([$recipient_email, $subject, $date]);
            
            if (!$check->fetch()) {
                $insert = $pdo->prepare("INSERT INTO fetched_emails (recipient_email, sender_name, subject, snippet, otp_code, received_date) VALUES (?, ?, ?, ?, ?, ?)");
                $insert->execute([$recipient_email, $sender, $subject, $snippet, $otp, $date]);
                echo "✅ Saved new email & OTP for: <strong>$recipient_email</strong><br>";
            }
        }
    } else {
        echo "No new unread emails found.<br>";
    }

    imap_close($inbox);
    echo "<hr>";
}

echo "<strong>Sync Complete for all accounts.</strong>";

function decode_imap_text($str){
    $result = '';
    $decode = imap_mime_header_decode($str);
    foreach($decode as $obj) {
        $result .= $obj->text;
    }
    return $result;
}
?>