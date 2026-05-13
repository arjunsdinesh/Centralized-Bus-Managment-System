<?php
  include("auth.php");
  include('../../db_connect/db.php');
  $Log_Id = $_SESSION['SESS_ADMIN_ID'];
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <?php include("include/css.php"); ?>
    <style>
        /* Emergency Theme Colors */
        .content-wrapper { background: #1a1a1a; } 
        .page-title { color: #ff4757 !important; font-weight: 800; letter-spacing: 1px; }
        
        /* The SOS Grid Card */
        .sos-card {
            border: none;
            background: #2d2d2d;
            border-radius: 15px;
            transition: all 0.3s;
            border-top: 4px solid #ff4757;
            position: relative;
        }
        .sos-card.unread {
            animation: border-pulse 2s infinite;
        }
        @keyframes border-pulse {
            0% { box-shadow: 0 0 0 0 rgba(255, 71, 87, 0.4); }
            70% { box-shadow: 0 0 0 15px rgba(255, 71, 87, 0); }
            100% { box-shadow: 0 0 0 0 rgba(255, 71, 87, 0); }
        }

        .passenger-img {
            width: 100px;
            height: 100px;
            border-radius: 12px;
            object-fit: cover;
            border: 3px solid #ff4757;
        }
        
        .stat-badge {
            background: rgba(255, 255, 255, 0.05);
            padding: 5px 10px;
            border-radius: 8px;
            color: #ccc;
            font-size: 12px;
        }

        .alert-blink {
            background: #ff4757;
            color: white;
            padding: 2px 10px;
            border-radius: 4px;
            font-size: 10px;
            animation: blinker 1s linear infinite;
        }
        @keyframes blinker { 50% { opacity: 0; } }
    </style>
</head>
<body>
    <audio id="sosSiren" loop>
        <source src="https://www.soundjay.com/buttons/beep-01a.mp3" type="audio/mpeg">
    </audio>

    <div class="container-scroller">
        <?php include("include/sidebar.php"); ?>
        <div class="container-fluid page-body-wrapper">
            <?php include("include/header.php"); ?>
            <div class="main-panel">
                <div class="content-wrapper">
                    
                    <div class="d-flex justify-content-between align-items-center mb-4">
                        <h3 class="page-title"><i class="mdi mdi-security"></i> EMERGENCY CONTROL GRID</h3>
                        <div class="text-right">
                            <span class="badge badge-outline-light">Live Feed: <?php echo date('H:i:s'); ?></span>
                        </div>
                    </div>

                    <div class="row">
                        <?php
                            // Fetching only unread or active emergencies
                            $result = $db->prepare("SELECT * FROM admin_notifications WHERE type='EMERGENCY' AND status='unread' ORDER BY id DESC");
                            $result->execute();
                            $count = $result->rowCount();

                            if($count == 0) {
                                echo '<div class="col-12 text-center py-5">
                                        <i class="mdi mdi-check-circle text-success" style="font-size: 50px;"></i>
                                        <h4 class="text-muted mt-3">All Clear. No Active Emergencies.</h4>
                                      </div>';
                            }

                            while($rows = $result->fetch()) {
                        ?>
                        <div class="col-xl-4 col-md-6 grid-margin stretch-card">
                            <div class="card sos-card unread shadow-lg">
                                <div class="card-body">
                                    <div class="d-flex justify-content-between align-items-start">
                                        <img src="../../app/photos/<?php echo $rows['p_photo']; ?>" class="passenger-img shadow-sm" alt="passenger">
                                        <div class="text-right">
                                            <span class="alert-blink mb-2 d-inline-block">LIVE SOS</span>
                                            <h6 class="text-muted small">ID: #<?php echo $rows['id']; ?></h6>
                                        </div>
                                    </div>

                                    <div class="mt-3">
                                        <h4 class="text-white font-weight-bold mb-1"><?php echo $rows['p_name']; ?></h4>
                                        <div class="d-flex mb-3">
                                            <span class="stat-badge mr-2"><?php echo $rows['p_gender']; ?></span>
                                            <span class="stat-badge"><?php echo $rows['p_age']; ?> Yrs</span>
                                        </div>
                                        
                                        <p class="text-danger font-weight-bold p-3 bg-dark rounded border-left border-danger">
                                            <i class="mdi mdi-bullhorn mr-2"></i> <?php echo $rows['message']; ?>
                                        </p>
                                    </div>

                                    <div class="row mt-4">
                                        <div class="col-6">
                                            <a href="tel:<?php echo $rows['Log_Id']; ?>" class="btn btn-danger btn-block btn-sm">
                                                <i class="mdi mdi-phone"></i> CALL
                                            </a>
                                        </div>
                                        <div class="col-6">
                                            <a href="resolve_sos.php?id=<?php echo $rows['id']; ?>" class="btn btn-success btn-block btn-sm">
                                                <i class="mdi mdi-check"></i> SOLVE
                                            </a>
                                        </div>
                                    </div>
                                    <div class="mt-3 text-center">
                                        <small class="text-muted"><i class="mdi mdi-clock-outline"></i> Received: <?php echo date('h:i A', strtotime($rows['date'])); ?></small>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <?php } ?>
                    </div>
                </div>
                <?php include("include/footer.php"); ?>
            </div>
        </div>
    </div>
    
    <?php include("include/js.php"); ?>

    <script>
        // Auto refresh page every 30 seconds
        setTimeout(function(){
           window.location.reload(1);
        }, 30000);

        // Play alert sound if there are active emergencies
        const sosCount = <?php echo $count; ?>;
        if(sosCount > 0) {
            const siren = document.getElementById('sosSiren');
            // Browser policy requires user interaction usually, 
            // but this helps if the admin is already active on page.
            siren.play().catch(e => console.log("Audio waiting for interaction"));
        }
    </script>
</body>
</html>