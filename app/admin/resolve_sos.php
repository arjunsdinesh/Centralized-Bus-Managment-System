<?php
include("auth.php");
include('../../db_connect/db.php');

if(isset($_GET['id'])) {
    $id = $_GET['id'];
    $sql = "UPDATE admin_notifications SET status = 'resolved' WHERE id = ?";
    $q = $db->prepare($sql);
    $q->execute([$id]);

    header("location: emergency_notifications.php");
}
?>