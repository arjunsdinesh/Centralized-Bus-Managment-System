<?php
include("auth.php");
include('db_connect/db.php');

if(isset($_GET['action']) && $_GET['action'] == 'sos') {
    $Log_Id = $_SESSION['SESS_PASSENGER_ID'];
    
    // Fetch specific data for the alert
    $stmt = $db->prepare("SELECT * FROM passenger WHERE Log_Id = ?");
    $stmt->execute([$Log_Id]);
    $p = $stmt->fetch();

    if($p) {
        $sql = "INSERT INTO admin_notifications (Log_Id, p_name, p_gender, p_age, p_photo, message, type, date) 
                VALUES (?, ?, ?, ?, ?, ?, 'EMERGENCY', NOW())";
        $q = $db->prepare($sql);
        $q->execute([
            $Log_Id, 
            $p['name'], 
            $p['sex'], 
            $p['age'], 
            $p['photo'], 
            "URGENT: SOS triggered by passenger!"
        ]);

        echo "<script>alert('SOS SENT! Help is on the way.'); window.location='home.php';</script>";
    }
}
?>