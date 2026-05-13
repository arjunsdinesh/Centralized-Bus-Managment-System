<?php
    // Fetch Passenger Profile
    $result = $db->prepare("SELECT * FROM passenger WHERE Log_Id=:logid");
    $result->execute(['logid' => $Log_Id]);
    $user = $result->fetch();

    $navname  = $user["name"];    
    $navcntno = $user["cntno"];
    $navphoto = $user["photo"];
    $navgen   = $user["sex"]; 
    $navage   = $user["age"];
?>
<style>
    .bg-sos {
        background: #ff0000 !important;
        color: #fff !important;
        font-weight: 800 !important;
        text-transform: uppercase;
        animation: sos-pulse 1s infinite;
    }
    @keyframes sos-pulse {
        0% { box-shadow: 0 0 0 0 rgba(255, 0, 0, 0.7); }
        70% { box-shadow: 0 0 0 15px rgba(255, 0, 0, 0); }
        100% { box-shadow: 0 0 0 0 rgba(255, 0, 0, 0); }
    }
</style>

<nav id="main-nav">
    <ul class="second-nav">
        
        <li>
            <a href="#" class="bg-danger sidebar-user d-flex align-items-center py-4 px-3 border-0 mb-0">
                <img src="app/photos/<?php echo $navphoto?>" class="img-fluid rounded-pill mr-3" width="70">
                <div class="text-white">
                    <h6 class="mb-0"><?php echo $navname?></h6>
                    <small><?php echo $navcntno?></small><br>
                    <span class="f-10 text-white-50">Version 1.32</span>
                </div>
             </a>
        </li>
        
        <li><a href="home.php"><i class="icofont-ui-home mr-2"></i> Home</a></li>
        <li>
            <a href="emergency_action.php?action=sos" class="bg-sos" onclick="return confirm('ACTIVATE SOS? This sends your identity and location to the Admin.')">
                <i class="icofont-warning-alt mr-2"></i> EMERGENCY SOS
            </a>
        </li>
        <li><a href="bus.php"><i class="icofont-sale-discount mr-2"></i> Bus</a></li>
        <li><a href="list_bus.php"><i class="icofont-list mr-2"></i> Listing</a></li>
        <li><a href="payment_fisrt.php"><i class="icofont-file-text mr-2"></i> Payment</a></li>
        <li><a href="wallet.php"><i class="icofont-id-card mr-2"></i> Wallet</a></li>
        <li><a href="transfer.php"><i class="icofont-ui-v-card mr-2"></i> Trasnfer</a></li>
        <li><a href="history.php"><i class="icofont-ui-v-card mr-2"></i> History</a></li>
        <li><a href="profile.php"><i class="icofont-ui-v-card mr-2"></i> Profile</a></li>
        <li>
            <a href="#"><i class="icofont-page mr-2"></i> Complaint</a>
            <ul>
                <li><a href="complaint_send.php">Send</a></li>
                <li><a href="complaint_view.php">View</a></li>
                <li><a href="complaint_reply.php">Reply</a></li>
            </ul>
        </li>
        <li><a href="index.php"><i class="icofont-ui-v-card mr-2"></i> Logout</a></li>
    </ul>
</nav>
