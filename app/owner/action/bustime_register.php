<?php
	include("../auth.php");
	include('../../../db_connect/db.php');
	
	$OLog_Id=$_GET["Log_Id"];
	$vno=$_GET["vno"];
	$location=$_GET["location"];
	$bname=$_GET["bname"];
	$frm=$_GET["frm"];
	$retrun=$_GET["retrun"];
	$rtrn=$_GET["rtrn"];
	$photo=$_GET["photo"];
	
	
	
	$sql = "insert into btimereg(OLog_Id,vno,bname,location,frm,rtrn,photo,retrun)values('$OLog_Id','$vno','$bname','$location','$frm','$rtrn','$photo','$retrun')";
	$q1 = $db->prepare($sql);
	$q1->execute();		

	header("location:../time_register_reg.php?vno=$vno");
?>
