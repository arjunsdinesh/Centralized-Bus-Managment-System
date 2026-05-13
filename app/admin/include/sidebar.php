<?php
    // Fetch Admin Profile
    $result = $db->prepare("select * from admin where Log_Id='$Log_Id'");
    $result->execute();
    for($i=0; $rows = $result->fetch(); $i++)
    {
        $sidebarname=$rows["name"];
        $sidebarphoto=$rows["photo"];
        $sidebarcntno=$rows["cntno"];
    }

    // NEW: Count unread emergency alerts for the badge
    $sos_count_query = $db->prepare("SELECT COUNT(*) FROM admin_notifications WHERE type='EMERGENCY' AND status='unread'");
    $sos_count_query->execute();
    $unread_sos = $sos_count_query->fetchColumn();
?>
<style>
    /* Emergency Sidebar Style */
    .nav-item.active-emergency > .nav-link {
        background: rgba(255, 71, 87, 0.1) !important;
    }
    .sos-badge-sidebar {
        background-color: #ff4757;
        color: white;
        font-weight: bold;
        border-radius: 50%;
        padding: 2px 6px;
        font-size: 10px;
        margin-left: auto;
        animation: pulse-red-sidebar 2s infinite;
    }
    @keyframes pulse-red-sidebar {
        0% { box-shadow: 0 0 0 0 rgba(255, 71, 87, 0.7); }
        70% { box-shadow: 0 0 0 5px rgba(255, 71, 87, 0); }
        100% { box-shadow: 0 0 0 0 rgba(255, 71, 87, 0); }
    }
</style>

<nav class="sidebar sidebar-offcanvas" id="sidebar">
    <div class="text-center sidebar-brand-wrapper d-flex align-items-center">
        <a class="sidebar-brand brand-logo" href="index.php"><img src="assets/images/logo.svg" alt="logo" /></a>
        <a class="sidebar-brand brand-logo-mini pl-4 pt-3" href="index.php"><img src="assets/images/logo-mini.svg" alt="logo" /></a>
    </div>
    <ul class="nav">
        <li class="nav-item nav-profile">
            <a href="profile.php" class="nav-link">
                <div class="nav-profile-image">
                    <img src="../photos/<?php echo $sidebarphoto;?>" alt="profile" style="object-fit: cover;" />
                    <span class="login-status online"></span>
                </div>
                <div class="nav-profile-text d-flex flex-column pr-3">
                    <span class="font-weight-medium mb-2"><?php echo $sidebarname;?></span>
                    <span class="font-weight-normal text-muted small"><?php echo $sidebarcntno;?></span>
                </div>
            </a>
        </li>

        <li class="nav-item <?php echo ($unread_sos > 0) ? 'active-emergency' : ''; ?>">
            <a class="nav-link" data-toggle="collapse" href="#emeg" aria-expanded="false" aria-controls="emeg">
                <i class="mdi mdi-alert-octagon menu-icon <?php echo ($unread_sos > 0) ? 'text-danger' : ''; ?>"></i>
                <span class="menu-title <?php echo ($unread_sos > 0) ? 'text-danger font-weight-bold' : ''; ?>">Emergency</span>
                <?php if($unread_sos > 0): ?>
                    <span class="sos-badge-sidebar"><?php echo $unread_sos; ?></span>
                <?php endif; ?>
                <i class="menu-arrow"></i>
            </a>
            <div class="collapse" id="emeg">
                <ul class="nav flex-column sub-menu">
                    <li class="nav-item">
                        <a class="nav-link text-danger font-weight-bold" href="emergency_notifications.php"> 
                            <i class="mdi mdi-view-grid mr-2"></i> Live Grid 
                        </a>
                    </li>
                </ul>
            </div>
        </li>

        <li class="nav-item">
            <a class="nav-link" data-toggle="collapse" href="#vowner" aria-expanded="false" aria-controls="vowner">
                <i class="mdi mdi-account-card-details menu-icon"></i>
                <span class="menu-title">Owner</span>
                <i class="menu-arrow"></i>
            </a>
            <div class="collapse" id="vowner">
                <ul class="nav flex-column sub-menu">
                    <li class="nav-item"> <a class="nav-link" href="owner_register.php">Register</a></li>
                    <li class="nav-item"> <a class="nav-link" href="owner_search.php">Search</a></li>
                </ul>
            </div>
        </li>

        <li class="nav-item">
            <a class="nav-link" data-toggle="collapse" href="#vregister" aria-expanded="false" aria-controls="vregister">
                <i class="mdi mdi-car menu-icon"></i>
                <span class="menu-title">Vehicle</span>
                <i class="menu-arrow"></i>
            </a>
            <div class="collapse" id="vregister">
                <ul class="nav flex-column sub-menu">
                    <li class="nav-item"> <a class="nav-link" href="vehicle_register.php">Register</a></li>
                    <li class="nav-item"> <a class="nav-link" href="vehicle_search.php">Search</a></li>
                </ul>
            </div>
        </li>
        
        <li class="nav-item">
            <a class="nav-link" data-toggle="collapse" href="#bus" aria-expanded="false" aria-controls="bus">
                <i class="mdi mdi-bus menu-icon"></i>
                <span class="menu-title">Bus</span>
                <i class="menu-arrow"></i>
            </a>
            <div class="collapse" id="bus">
                <ul class="nav flex-column sub-menu">
                    <li class="nav-item"> <a class="nav-link" href="bus_search.php">Search</a></li>
                </ul>
            </div>
        </li>

        <li class="nav-item">
            <a class="nav-link" data-toggle="collapse" href="#driver" aria-expanded="false" aria-controls="driver">
                <i class="mdi mdi-account-tie menu-icon"></i>
                <span class="menu-title">Driver</span>
                <i class="menu-arrow"></i>
            </a>
            <div class="collapse" id="driver">
                <ul class="nav flex-column sub-menu">
                    <li class="nav-item"> <a class="nav-link" href="driver_search.php">Search</a></li>
                </ul>
            </div>
        </li>

        <li class="nav-item">
            <a class="nav-link" data-toggle="collapse" href="#conductor" aria-expanded="false" aria-controls="conductor">
                <i class="mdi mdi-account-check menu-icon"></i>
                <span class="menu-title">Conductor</span>
                <i class="menu-arrow"></i>
            </a>
            <div class="collapse" id="conductor">
                <ul class="nav flex-column sub-menu">
                    <li class="nav-item"> <a class="nav-link" href="conductor_search.php">Search</a></li>
                </ul>
            </div>
        </li>

        <li class="nav-item">
            <a class="nav-link" data-toggle="collapse" href="#message" aria-expanded="false" aria-controls="message">
                <i class="mdi mdi-message-text menu-icon"></i>
                <span class="menu-title">Message</span>
                <i class="menu-arrow"></i>
            </a>
            <div class="collapse" id="message">
                <ul class="nav flex-column sub-menu">
                    <li class="nav-item"> <a class="nav-link" href="message.php">View</a></li>
                    <li class="nav-item"> <a class="nav-link" href="message_reply.php">Reply</a></li>
                </ul>
            </div>
        </li>
    </ul>
</nav>