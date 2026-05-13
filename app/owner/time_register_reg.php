<?php
	include("auth.php");
	include('../../db_connect/db.php');
	$Log_Id=$_SESSION['SESS_OWNER_ID'];
	
	$vno=$_GET["vno"];
	$result = $db->prepare("select * from vehicle where vno='$vno'");
	$result->execute();
	for($i=0; $rows = $result->fetch(); $i++)
	{
		$photo=$rows["photo"];
		$bname=$rows["bname"];
	}
?>
<!DOCTYPE html>
<html lang="en">
  <head>
  <?php
    include("include/css.php");
  ?>
  </head>
  <body>
    <div class="container-scroller">
    <?php
        include("include/sidebar.php");
    ?>
      <div class="container-fluid page-body-wrapper">
      <?php
        include("include/header.php");
      ?>
        <div class="main-panel">
          <div class="content-wrapper">
            <div class="page-header">
              <h3 class="page-title">Bus</h3>
              <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                  <li class="breadcrumb-item"><a href="index.php">Home</a></li>
                  <li class="breadcrumb-item active" aria-current="page"> Time </li>
                </ol>
              </nav>
            </div>
            <div class="row">
              <div class="col-12  grid-margin">
                <div class="card">
                  <div class="card-body">
                    <h4 class="card-title">New Rime Register</h4>
                    <hr>
                    <form action="action/bustime_register.php" method="get" enctype="multipart/form-data" autocomplete="off">
						<div class="row">
							<div class="col-md-3">
								<div class="form-group">
									<label class="control-label mb-10">Start</label>
									<input type="hidden" name="Log_Id" value="<?php echo $Log_Id;?>">
                                    <input type="hidden" name="vno" value="<?php echo $vno;?>">
                                    <input type="hidden" name="photo" value="<?php echo $photo;?>">
                                    <input type="hidden" name="bname" value="<?php echo $bname;?>">
                                    <input type="text" class="form-control" placeholder="Location" name="location" required>
								</div>
							</div>							
							<div class="col-md-3">
								<div class="form-group">
									<label class="control-label mb-10" style="color:red">Time (H:M:AM/PM)</label>
									<input type="text" class="form-control" name="frm" required>
								</div>
							</div>
                            <div class="col-md-3">
								<div class="form-group">
									<label class="control-label mb-10">Retrun</label>
									<input type="text" class="form-control" name="retrun" required>
								</div>
							</div>
                            <div class="col-md-3">
								<div class="form-group">
									<label class="control-label mb-10" style="color:red">Time (H:M:AM/PM)</label>
									<input type="text" class="form-control" name="rtrn" required>
								</div>
							</div>
							<div class="clearfix"></div>
							<div class="col-md-12 text-center">
								<input type="submit" value="Register" class="btn btn-primary pull-right">
							</div>
						</div>
					</form>
					<hr>
					<table class="table table-hover">
                        <thead>
                          <tr>
                            <th>#</th>
                            <th>Start</th>
                            <th>Time</th>
                            <th>Return</th>
                            <th>Time</th>
							<th>Action</th>
                          </tr>
                        </thead>
                        <tbody>
                        <?php
						$result = $db->prepare("select * from btimereg where vno='$vno' and OLog_Id='$Log_Id'");
						$result->execute();
						for($i=1; $rows = $result->fetch(); $i++)
						{
							$bus_tid = $rows['bus_tid'];	
						?>
                          <tr>
                            <td><?php echo $i;?></td>
                            <td><?php echo $rows["location"];?></td>
                            <td><?php echo $rows["frm"];?></td>
                            <td><?php echo $rows["retrun"];?></td>
							<td><?php echo $rows["rtrn"];?></td>
                            <td>
                              <a href="action/btime_remove.php<?php echo '?bus_tid='.$bus_tid; ?>" class="btn btn-warning">Remove</a>
                            </td>
                          </tr>
                         <?php
						}
						 ?> 
                        </tbody>
                      </table>
                  </div>
                </div>
              </div>
              
              
            </div>
          </div>
          <?php
            include("include/footer.php");
          ?>
        </div>
        <!-- main-panel ends -->
      </div>
      <!-- page-body-wrapper ends -->
    </div>
    <!-- container-scroller -->
    <?php
        include("include/js.php");
    ?>
  </body>
</html>