<?php
    include("auth.php");
    include('db_connect/db.php');
    
    // Get session and URL parameters
    $Log_Id = $_SESSION['SESS_PASSENGER_ID'];
    $location = isset($_GET["location"]) ? $_GET["location"] : "Not Specified";
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bus Track - <?php echo $location; ?></title>
    <?php include("include/css.php"); ?>
    
    <style>
        /* Modern App Theme CSS */
        body { background-color: #f8f9fa; font-family: 'Inter', sans-serif; }
        .osahan-header-nav { border-bottom-left-radius: 20px; border-bottom-right-radius: 20px; }
        
        /* Bus Card Styling */
        .bus-card {
            border: none;
            border-radius: 16px;
            transition: all 0.3s ease;
            overflow: hidden;
            border-left: 5px solid #dc3545;
        }
        .bus-card:hover { transform: translateY(-3px); box-shadow: 0 10px 20px rgba(0,0,0,0.1) !important; }
        
        /* Live Pulse Animation */
        .pulse-icon {
            display: inline-block;
            width: 10px;
            height: 10px;
            background-color: #28a745;
            border-radius: 50%;
            margin-right: 6px;
            box-shadow: 0 0 0 rgba(40, 167, 69, 0.4);
            animation: pulse-animation 1.5s infinite;
        }
        @keyframes pulse-animation {
            0% { transform: scale(0.95); box-shadow: 0 0 0 0 rgba(40, 167, 69, 0.7); }
            70% { transform: scale(1); box-shadow: 0 0 0 8px rgba(40, 167, 69, 0); }
            100% { transform: scale(0.95); box-shadow: 0 0 0 0 rgba(40, 167, 69, 0); }
        }

        /* Tracking Timeline Model */
        .tracking-wrap { display: flex; justify-content: space-between; position: relative; padding: 20px 0; }
        .tracking-wrap::before {
            content: '';
            position: absolute;
            top: 35px; left: 10%; right: 10%;
            height: 2px; background: #e0e0e0;
            z-index: 1;
        }
        .track-step { position: relative; z-index: 2; text-align: center; flex: 1; }
        .step-icon {
            width: 32px; height: 32px;
            background: #fff; border: 2px solid #e0e0e0;
            border-radius: 50%; line-height: 28px;
            margin: 0 auto 8px; color: #adb5bd;
            font-size: 14px;
        }
        .track-step.active .step-icon { border-color: #dc3545; color: #dc3545; background: #fff1f2; }
        .bus-move { animation: bus-bounce 2s infinite ease-in-out; color: #dc3545 !important; }
        @keyframes bus-bounce { 0%, 100% { transform: translateY(0); } 50% { transform: translateY(-6px); } }
        
        .map-frame { border-radius: 20px; box-shadow: 0 4px 15px rgba(0,0,0,0.08); overflow: hidden; }
        .route-info-badge { background: rgba(255,255,255,0.2); padding: 4px 12px; border-radius: 50px; font-size: 12px; }
    </style>
</head>
<body class="bg-light">

<div class="osahan-listing">
    <div class="osahan-header-nav shadow-sm p-3 d-flex align-items-center bg-danger text-white">
        <a class="text-white mr-3" href="home.php"><i class="icofont-rounded-left h4 mb-0"></i></a>
        <div>
            <h6 class="mb-0 text-white font-weight-bold">Live Bus Tracker</h6>
            <span class="route-info-badge text-uppercase"><i class="icofont-location-pin"></i> <?php echo $location; ?></span>
        </div>
        <div class="ml-auto">
            <a class="toggle osahan-toggle h4 m-0 text-white" href="#"><i class="icofont-navigation-menu"></i></a>
        </div>
    </div>

    <div class="container-fluid p-3">
        <div class="row"> 
            <div class="col-lg-6 mb-4">
                <div class="map-frame">
                    <iframe 
                        width="100%" 
                        height="400" 
                        frameborder="0" 
                        scrolling="no" 
                        marginheight="0" 
                        marginwidth="0" 
                        src="https://maps.google.com/maps?q=<?php echo urlencode($location); ?>&t=&z=14&ie=UTF8&iwloc=&output=embed">
                    </iframe>
                </div>
                <a href="bus.php" class="btn btn-danger btn-block rounded-pill mt-4 py-2 shadow-sm">
                    <i class="icofont-search-1 mr-2"></i> Change Route
                </a>
            </div>

            <div class="col-lg-6">
                <h6 class="font-weight-bold mb-3 text-dark">Active Buses on this Route</h6>
                
                <?php
                    // Prepared statement for security
                    $query = "SELECT * FROM btimereg WHERE (location=:loc OR retrun=:loc)";
                    $result = $db->prepare($query);
                    $result->bindParam(':loc', $location);
                    $result->execute();
                    
                    if($result->rowCount() == 0) {
                        echo '<div class="alert alert-custom bg-white shadow-sm rounded-lg">
                                <i class="icofont-info-circle text-danger mr-2"></i> No active buses found for this location.
                              </div>';
                    }

                    while($rows = $result->fetch()) {
                ?>
                <div class="card bus-card shadow-sm mb-3">
                    <div class="card-body">
                        <div class="d-flex justify-content-between">
                            <div class="d-flex align-items-center mb-3">
                                <div class="bg-danger text-white p-2 rounded-lg mr-3">
                                    <i class="icofont-bus h5 mb-0"></i>
                                </div>
                                <div>
                                    <h6 class="mb-0 font-weight-bold"><?php echo $rows["bname"]; ?></h6>
                                    <small class="text-success font-weight-bold">
                                        <span class="pulse-icon"></span> LIVE TRACKING
                                    </small>
                                </div>
                            </div>
                            <div class="text-right">
                                <span class="badge badge-light border text-muted px-3 py-2 rounded-pill">ID: #<?php echo rand(1000, 9999); ?></span>
                            </div>
                        </div>

                        <div class="tracking-wrap">
                            <div class="track-step active">
                                <div class="step-icon"><i class="icofont-google-map"></i></div>
                                <div class="small font-weight-bold"><?php echo $rows["location"]; ?></div>
                                <div class="text-danger small font-weight-bold"><?php echo $rows["frm"]; ?></div>
                            </div>
                            
                            <div class="track-step active">
                                <div class="step-icon bus-move"><i class="icofont-bus-alt-1"></i></div>
                                <div class="small text-muted">In Transit</div>
                            </div>

                            <div class="track-step">
                                <div class="step-icon"><i class="icofont-location-pin"></i></div>
                                <div class="small font-weight-bold text-muted"><?php echo $rows["retrun"]; ?></div>
                                <div class="text-muted small"><?php echo $rows["rtrn"]; ?></div>
                            </div>
                        </div>

                        <div class="mt-3 p-3 bg-light rounded-lg d-flex justify-content-between align-items-center">
                            <div>
                                <p class="mb-0 small text-muted">Estimated Arrival</p>
                                <span class="font-weight-bold text-dark">12 Mins</span>
                            </div>
                             <a href="bus-details.php<?php echo '?bname='.$rows["bname"]; ?>" class="btn btn-danger btn-sm rounded-pill px-4">
                           Details</a>
                        </div>
                    </div>
                </div>
                <?php } ?>
            </div>      
        </div>
    </div>
</div>

<?php include("include/sidebar.php"); ?>
<?php include("include/js.php"); ?>

</body>
</html>