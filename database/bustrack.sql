-- phpMyAdmin SQL Dump
-- version 5.0.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 12, 2026 at 11:01 AM
-- Server version: 10.4.11-MariaDB
-- PHP Version: 7.4.3

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `bustrack`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `user_id` bigint(21) NOT NULL,
  `Log_Id` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `cntno` varchar(200) DEFAULT NULL,
  `email` text DEFAULT NULL,
  `password` text DEFAULT NULL,
  `photo` text DEFAULT NULL,
  `addrs` text NOT NULL,
  `age` varchar(200) NOT NULL,
  `sex` varchar(200) NOT NULL,
  `date` date NOT NULL,
  `user_type` varchar(200) NOT NULL,
  `OLog_Id` varchar(200) NOT NULL,
  `lno` varchar(200) NOT NULL,
  `ldate` date NOT NULL,
  `vno` varchar(200) NOT NULL,
  `ulocation` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`user_id`, `Log_Id`, `name`, `cntno`, `email`, `password`, `photo`, `addrs`, `age`, `sex`, `date`, `user_type`, `OLog_Id`, `lno`, `ldate`, `vno`, `ulocation`) VALUES
(1, 'DRV8889793297896', 'RTO Palakkad', '7894653216', 'admin@gmail.com', 'admin', 'Penguins.jpg', 'PALAKKAD', '20', '', '2023-01-23', 'Admin', '', '', '0000-00-00', '', 'Palakkad');

-- --------------------------------------------------------

--
-- Table structure for table `admin_notifications`
--

CREATE TABLE `admin_notifications` (
  `id` int(11) NOT NULL,
  `Log_Id` varchar(100) DEFAULT NULL,
  `p_name` varchar(100) DEFAULT NULL,
  `p_gender` varchar(10) DEFAULT NULL,
  `p_age` int(11) DEFAULT NULL,
  `p_photo` varchar(255) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `type` varchar(20) DEFAULT NULL,
  `date` datetime DEFAULT NULL,
  `status` varchar(10) DEFAULT 'unread'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `admin_notifications`
--

INSERT INTO `admin_notifications` (`id`, `Log_Id`, `p_name`, `p_gender`, `p_age`, `p_photo`, `message`, `type`, `date`, `status`) VALUES
(3, 'BDRV239855963085', 'Sajna', 'Female', 21, 'IMG-20210103-WA0038.jpg', 'URGENT: SOS triggered by passenger!', 'EMERGENCY', '2026-03-12 14:54:20', 'unread');

-- --------------------------------------------------------

--
-- Table structure for table `btimereg`
--

CREATE TABLE `btimereg` (
  `bus_tid` int(11) NOT NULL,
  `OLog_Id` varchar(200) NOT NULL,
  `vno` varchar(200) NOT NULL,
  `bname` varchar(200) NOT NULL,
  `location` varchar(200) NOT NULL,
  `frm` varchar(200) NOT NULL,
  `retrun` varchar(200) NOT NULL,
  `rtrn` varchar(200) NOT NULL,
  `photo` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `btimereg`
--

INSERT INTO `btimereg` (`bus_tid`, `OLog_Id`, `vno`, `bname`, `location`, `frm`, `retrun`, `rtrn`, `photo`) VALUES
(1, 'BDRV562825482946', 'KL09AL2717', 'Baghyalakshmi', 'Kottayi junction', '2:10:PM', 'Kottayi junction', '5:20:PM', 'rajan bus.jpg'),
(3, 'BDRV562825482946', 'KL09AL2717', 'Baghyalakshmi', 'Perumkulagara', '2:15:PM', 'Perumkulagara', '5:15:PM', 'rajan bus.jpg'),
(4, 'BDRV562825482946', 'KL09AL2717', 'Baghyalakshmi', 'Ayyamkulam', '2:21:PM', 'Ayyamkulam', '5:09:PM', 'rajan bus.jpg'),
(5, 'BDRV562825482946', 'KL09AL2717', 'Baghyalakshmi', 'Odanur', '2:22:PM', 'Odanur', '5:08:PM', 'rajan bus.jpg'),
(6, 'BDRV562825482946', 'KL09AL2717', 'Baghyalakshmi', 'Mariyyamkode', '2:24:PM', 'Mariyyamkode', '5:06:PM', 'rajan bus.jpg'),
(7, 'BDRV562825482946', 'KL09AL2717', 'Baghyalakshmi', 'Palapotta', '2:27:PM', 'Palapotta', '5:03:PM', 'rajan bus.jpg'),
(8, 'BDRV562825482946', 'KL09AL2717', 'Baghyalakshmi', 'Anikkode', '2:29:PM', 'Anikkode', '5:01:PM', 'rajan bus.jpg'),
(9, 'BDRV562825482946', 'KL09AL2717', 'Baghyalakshmi', 'Pudur', '2:32:PM', 'Pudur', '4:58:PM', 'rajan bus.jpg'),
(10, 'BDRV562825482946', 'KL09AL2717', 'Baghyalakshmi', 'Pallikulam', '2:39:PM', 'Palikulam', '4:51:PM', 'rajan bus.jpg'),
(11, 'BDRV562825482946', 'KL09AL2717', 'Baghyalakshmi', 'Mercy', '2:44:PM', 'Mercy', '4:46:PM', 'rajan bus.jpg'),
(12, 'BDRV562825482946', 'KL09AL2717', 'Baghyalakshmi', 'Chakkanthara', '2:47:PM', 'Chakkanthara', '4:43:PM', 'rajan bus.jpg'),
(13, 'BDRV562825482946', 'KL09AL2717', 'Baghyalakshmi', 'Noorni', '2:48:PM', 'Noorni', '4:42:PM', 'rajan bus.jpg'),
(14, 'BDRV562825482946', 'KL09AL2717', 'Baghyalakshmi', 'KSRTC', '2:49:PM', 'KSRTC', '4:41:PM', 'rajan bus.jpg'),
(15, 'BDRV562825482946', 'KL09AL2717', 'Baghyalakshmi', 'Mission', '2:52:PM', 'Mission', '4:38:PM', 'rajan bus.jpg'),
(16, 'BDRV562825482946', 'KL09AL2717', 'Baghyalakshmi', 'Govt Hospital', '2:57:PM', 'Govt Hospital', '4:33:PM', 'rajan bus.jpg'),
(17, 'BDRV562825482946', 'KL09AL2717', 'Baghyalakshmi', 'Stadium', '3:00:PM', 'Stadium', '4:30:PM', 'rajan bus.jpg'),
(18, 'BDRV350479107985', 'KL01AV1234', 'Sreerama', 'Pudanur', '8:07:AM', 'Pudanur', '10:02:AM', 'sreerama.jpg'),
(19, 'BDRV350479107985', 'KL01AV1234', 'Sreerama', '9th Mile', '8:08:AM', '9th Mile', '10:00:AM', 'sreerama.jpg'),
(20, 'BDRV350479107985', 'KL01AV1234', 'Sreerama', 'Mundur', '8:10:AM', 'Mundur', '9:58:AM', 'sreerama.jpg'),
(21, 'BDRV350479107985', 'KL01AV1234', 'Sreerama', 'Poriyani', '8:17:AM', 'Poriyani', '9:56:AM', 'sreerama.jpg'),
(22, 'BDRV350479107985', 'KL01AV1234', 'Sreerama', 'Seenayi', '8:19:AM', 'Seenayi', '9:54:AM', 'sreerama.jpg'),
(23, 'BDRV350479107985', 'KL01AV1234', 'Sreerama', 'Panniyampadam', '8:20:AM', 'Panniyampadam', '9:53:AM', 'sreerama.jpg'),
(24, 'BDRV350479107985', 'KL01AV1234', 'Sreerama', 'Muttikulanagara', '8:21:AM', 'Muttikulangara', '9:50:AM', 'sreerama.jpg'),
(25, 'BDRV350479107985', 'KL01AV1234', 'Sreerama', 'Pudupiriyaram', '8:24:AM', 'Pudupiriyaram', '9:46:AM', 'sreerama.jpg'),
(26, 'BDRV350479107985', 'KL01AV1234', 'Sreerama', 'Esate', '8:26:AM', 'Esatate', '9:43:AM', 'sreerama.jpg'),
(27, 'BDRV350479107985', 'KL01AV1234', 'Sreerama', 'Thanav', '8:28:AM', 'Thanav', '9:40:AM', 'sreerama.jpg'),
(28, 'BDRV350479107985', 'KL01AV1234', 'Sreerama', 'Olavakkod', '8:30:AM', 'Olavakkod', '9:03:AM', 'sreerama.jpg'),
(29, 'BDRV350479107985', 'KL01AV1234', 'Sreerama', 'Govt Victoria', '8:42:AM', 'Govt Victoria', '9:29:AM', 'sreerama.jpg'),
(31, 'BDRV350479107985', 'KL01AV1234', 'Sreerama', 'Moyans', '8:43:AM', 'Moyans', '9:28:AM', 'sreerama.jpg'),
(32, 'BDRV350479107985', 'KL01AV1234', 'Sreerama', 'Post Office', '8:45:AM', 'Post Office', '9:23:AM', 'sreerama.jpg'),
(33, 'BDRV350479107985', 'KL01AV1234', 'Sreerama', 'Stadium', '8:48:AM', 'Stadium', '9:23:AM', 'sreerama.jpg'),
(34, 'BDRV562825482946', 'KL07CP7235', 'Gurudevan', 'Town  Stand', '3;40pm', 'Town Stand', '5:55pm', 'gurudevan.jpg'),
(35, 'BDRV562825482946', 'KL07CP7235', 'Gurudevan', 'Moyans', '3:48pm', 'Moyans', '5:32pm', 'gurudevan.jpg'),
(36, 'BDRV562825482946', 'KL07CP7235', 'Gurudevan', 'PMG', '3:51pm', 'PMG', '5:29pm', 'gurudevan.jpg'),
(37, 'BDRV562825482946', 'KL07CP7235', 'Gurudevan', 'Shekaripuram', '3:57pm', 'Shekaripuram', '5:23pm', 'gurudevan.jpg'),
(38, 'BDRV562825482946', 'KL07CP7235', 'Gurudevan', 'Puthiyapalam', '4:02pm', 'Puthiyapalam', '5:18pm', 'gurudevan.jpg'),
(39, 'BDRV562825482946', 'KL07CP7235', 'Gurudevan', 'Olavakkode', '4:05pm', 'Olavakkode', '5:15pm', 'gurudevan.jpg'),
(40, 'BDRV562825482946', 'KL07CP7235', 'Gurudevan', 'Thanav', '4:07pm', 'Thanav', '5:13pm', 'gurudevan.jpg'),
(41, 'BDRV562825482946', 'KL07CP7235', 'Gurudevan', 'Division Office', '4:11pm', 'Division Office', '5:09pm', 'gurudevan.jpg'),
(42, 'BDRV562825482946', 'KL07CP7235', 'Gurudevan', 'St.Thomas', '4:16pm', 'St.Thomas', '5:04pm', 'gurudevan.jpg'),
(43, 'BDRV562825482946', 'KL07CP7235', 'Gurudevan', 'Kallekulangara', '4:21pm', 'Kallekulangara', '4:59pm', 'gurudevan.jpg'),
(44, 'BDRV562825482946', 'KL07CP7235', 'Gurudevan', 'Railway Hospital', '4:23pm', 'Railway Hospital', '4:57pm', 'gurudevan.jpg'),
(45, 'BDRV562825482946', 'KL07CP7235', 'Gurudevan', 'Ummini School', '4:26pm', 'Ummini School', '4:54pm', 'gurudevan.jpg'),
(46, 'BDRV562825482946', 'KL07CP7235', 'Gurudevan', 'Mayapuram', '4:30pm', 'Mayapuram', '4:50pm', 'gurudevan.jpg'),
(47, 'BDRV562825482946', 'KL07CP7235', 'Gurudevan', 'Farm', '4:32pm', 'Farm', '4:48pm', 'gurudevan.jpg'),
(48, 'BDRV562825482946', 'KL07CP7235', 'Gurudevan', 'Lead College', '4:35pm', 'Lead College', '4:45pm', 'gurudevan.jpg'),
(49, 'BDRV562825482946', 'KL07CP7235', 'Gurudevan', 'Plaza Junction', '4:38pm', 'Plaza Junction', '4:42pm', 'gurudevan.jpg'),
(50, 'BDRV562825482946', 'KL07CP7235', 'Gurudevan', 'Ambalam', '4:4OPM', 'Ambalam', '4:40pm', 'gurudevan.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `concession`
--

CREATE TABLE `concession` (
  `stid_id` int(11) NOT NULL,
  `Log_Id` varchar(200) NOT NULL,
  `name` varchar(200) NOT NULL,
  `age` varchar(200) NOT NULL,
  `sex` varchar(200) NOT NULL,
  `addr` varchar(200) NOT NULL,
  `cntno` varchar(200) NOT NULL,
  `clge` varchar(200) NOT NULL,
  `aadhar` text NOT NULL,
  `idcrd` text NOT NULL,
  `photo` text NOT NULL,
  `email` varchar(200) NOT NULL,
  `password` varchar(200) NOT NULL,
  `cstatus` varchar(200) NOT NULL,
  `date` date NOT NULL,
  `user_type` varchar(200) NOT NULL,
  `ulocation` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `concession`
--

INSERT INTO `concession` (`stid_id`, `Log_Id`, `name`, `age`, `sex`, `addr`, `cntno`, `clge`, `aadhar`, `idcrd`, `photo`, `email`, `password`, `cstatus`, `date`, `user_type`, `ulocation`) VALUES
(1, 'BDRV265800222924', 'Nihala', '20', 'Female', 'Bushra Manzil, Thirunallayi, Manalancheri (po), Palakkad', '9633808289', 'Mercy College Palakkad', 'nihala.jpg', 'WhatsApp Image 2025-02-08 at 10.43.16_00e720cb.jpg', 'WhatsApp Image 2025-02-08 at 10.40.36_72c133f8.jpg', 'nihalasherin624@gmail.com', 'Nihala123@', 'Accept', '2025-02-08', 'Student', 'Palakkad');

-- --------------------------------------------------------

--
-- Table structure for table `conductor`
--

CREATE TABLE `conductor` (
  `cond_id` bigint(21) NOT NULL,
  `OLog_Id` varchar(200) NOT NULL,
  `Log_Id` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `age` varchar(200) DEFAULT NULL,
  `sex` text DEFAULT NULL,
  `ulocation` text DEFAULT NULL,
  `addrs` text DEFAULT NULL,
  `cntno` text NOT NULL,
  `lno` varchar(200) NOT NULL,
  `ldate` date NOT NULL,
  `vno` varchar(200) NOT NULL,
  `user_type` varchar(200) NOT NULL,
  `email` varchar(200) NOT NULL,
  `password` varchar(200) NOT NULL,
  `photo` text NOT NULL,
  `date` date NOT NULL,
  `status` varchar(200) NOT NULL,
  `bassign` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `conductor`
--

INSERT INTO `conductor` (`cond_id`, `OLog_Id`, `Log_Id`, `name`, `age`, `sex`, `ulocation`, `addrs`, `cntno`, `lno`, `ldate`, `vno`, `user_type`, `email`, `password`, `photo`, `date`, `status`, `bassign`) VALUES
(1, 'BDRV562825482946', 'BDRV567657016432', 'RAVI', '30', 'Male', 'Estate', 'Kannan house, Estate, Olavakkod, Palakkad ', '3456789012', '41/1468/2003', '2006-02-12', 'KL09AL2717', 'Conductor', 'ravi123@gmail.com', 'ravi123', 'ravi.jpg', '2025-02-01', 'allow', 'KL09AL2717');

-- --------------------------------------------------------

--
-- Table structure for table `deposit`
--

CREATE TABLE `deposit` (
  `wlt_id` int(11) NOT NULL,
  `Log_Id` varchar(200) NOT NULL,
  `cntno` varchar(200) NOT NULL,
  `name` varchar(200) NOT NULL,
  `age` varchar(200) NOT NULL,
  `sex` varchar(200) NOT NULL,
  `addr` varchar(200) NOT NULL,
  `email` varchar(200) NOT NULL,
  `waltid` varchar(200) NOT NULL,
  `amt` double NOT NULL,
  `date` date NOT NULL,
  `status` varchar(200) NOT NULL,
  `OLog_Id` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `deposit`
--

INSERT INTO `deposit` (`wlt_id`, `Log_Id`, `cntno`, `name`, `age`, `sex`, `addr`, `email`, `waltid`, `amt`, `date`, `status`, `OLog_Id`) VALUES
(1, 'BDRV239855963085', '1234567890', 'Sajna', '21', 'Female', 'Thekkumuri (ho), Puthanur(po), Mundur, Palakkad', 'sajnajamal528@gmail.com', '512313', 100, '2025-02-08', 'Deposit', 'BDRV562825482946'),
(2, 'BDRV239855963085', '1234567890', 'Sajna', '21', 'Female', 'Thekkumuri (ho), Puthanur(po), Mundur, Palakkad', 'sajnajamal528@gmail.com', '512313', 100, '2025-02-08', 'Deposit', 'BDRV562825482946');

-- --------------------------------------------------------

--
-- Table structure for table `driver`
--

CREATE TABLE `driver` (
  `drv_id` bigint(21) NOT NULL,
  `OLog_Id` varchar(200) NOT NULL,
  `Log_Id` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `age` varchar(200) DEFAULT NULL,
  `sex` text DEFAULT NULL,
  `ulocation` text DEFAULT NULL,
  `addrs` text DEFAULT NULL,
  `cntno` text NOT NULL,
  `lno` varchar(200) NOT NULL,
  `ldate` date NOT NULL,
  `vno` varchar(200) NOT NULL,
  `user_type` varchar(200) NOT NULL,
  `email` varchar(200) NOT NULL,
  `password` varchar(200) NOT NULL,
  `photo` text NOT NULL,
  `date` date NOT NULL,
  `status` varchar(200) NOT NULL,
  `bassign` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `driver`
--

INSERT INTO `driver` (`drv_id`, `OLog_Id`, `Log_Id`, `name`, `age`, `sex`, `ulocation`, `addrs`, `cntno`, `lno`, `ldate`, `vno`, `user_type`, `email`, `password`, `photo`, `date`, `status`, `bassign`) VALUES
(1, 'BDRV562825482946', 'BDRV875653852071', 'Mohan', '35', 'Male', 'Parli', 'Mohan bavan, parli (po), palakkad', '2345678901', '5/0000/2010', '2010-02-02', 'KL09AL2717', 'Driver', 'mohan123@gmail.com', 'mohan123', 'mohan.jpg', '2025-02-01', 'allow', 'KL09AL2717'),
(2, 'BDRV350479107985', 'BDRV561979878054', 'Krishnakumar', '40', 'Male', 'Tharekkad', 'Krishna house, Tharekkad, Palakkad', '3456789012', 'kL01AB999', '2009-05-21', 'KL01AV1234', 'Driver', 'krishnakumar123@gmail.com', 'Krishnakumar123', 'krishnakumar.jpg', '2025-02-08', 'allow', 'KL01AV1234');

-- --------------------------------------------------------

--
-- Table structure for table `message`
--

CREATE TABLE `message` (
  `msg_id` bigint(21) NOT NULL,
  `Log_Id` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `subj` varchar(15) DEFAULT NULL,
  `descp` text DEFAULT NULL,
  `cdate` text DEFAULT NULL,
  `data` date NOT NULL,
  `reply` text DEFAULT NULL,
  `reply_date` date DEFAULT NULL,
  `status` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `notification`
--

CREATE TABLE `notification` (
  `not_id` int(11) NOT NULL,
  `Log_Id` varchar(200) NOT NULL,
  `subj` text NOT NULL,
  `dscp` text NOT NULL,
  `date` date NOT NULL,
  `photo` varchar(200) NOT NULL,
  `name` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `notification`
--

INSERT INTO `notification` (`not_id`, `Log_Id`, `subj`, `dscp`, `date`, `photo`, `name`) VALUES
(1, 'BDRV567657016432', 'payment pending', 'student nihala sherin didnt made payment its pending', '2025-02-08', 'ravi.jpg', 'RAVI');

-- --------------------------------------------------------

--
-- Table structure for table `owner`
--

CREATE TABLE `owner` (
  `own_id` bigint(21) NOT NULL,
  `Log_Id` varchar(255) DEFAULT NULL,
  `aadharno` varchar(255) DEFAULT NULL,
  `name` varchar(200) DEFAULT NULL,
  `age` varchar(200) DEFAULT NULL,
  `cntno` text DEFAULT NULL,
  `sex` text DEFAULT NULL,
  `addrs` text NOT NULL,
  `ulocation` varchar(200) NOT NULL,
  `email` varchar(200) NOT NULL,
  `password` varchar(200) NOT NULL,
  `user_type` varchar(200) NOT NULL,
  `photo` text NOT NULL,
  `date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `owner`
--

INSERT INTO `owner` (`own_id`, `Log_Id`, `aadharno`, `name`, `age`, `cntno`, `sex`, `addrs`, `ulocation`, `email`, `password`, `user_type`, `photo`, `date`) VALUES
(1, 'BDRV562825482946', '123456789001', 'RAJAN', '45', '1234567890', 'Male', 'Rajan house, Pudanur (po), Mundur ,Palakkad', 'Mundur', 'rajanraj123@gmail.com', 'rajan123', 'Owner', 'rajan.jpg', '2025-02-01'),
(2, 'BDRV350479107985', '123456789012', 'Rahul', '35', '2345678912', 'Male', 'Kottakkal (ho), Ottapalam, Palakkad', 'Ottapalam', 'rahul123@gmail.com', 'Rahul123', 'Owner', 'rahul.jpg', '2025-02-08');

-- --------------------------------------------------------

--
-- Table structure for table `passenger`
--

CREATE TABLE `passenger` (
  `user_id` bigint(21) NOT NULL,
  `Log_Id` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `age` varchar(200) DEFAULT NULL,
  `sex` varchar(200) DEFAULT NULL,
  `addr` text DEFAULT NULL,
  `cntno` varchar(200) DEFAULT NULL,
  `photo` text NOT NULL,
  `email` varchar(200) NOT NULL,
  `password` varchar(200) NOT NULL,
  `date` date NOT NULL,
  `user_type` varchar(200) NOT NULL,
  `ulocation` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `passenger`
--

INSERT INTO `passenger` (`user_id`, `Log_Id`, `name`, `age`, `sex`, `addr`, `cntno`, `photo`, `email`, `password`, `date`, `user_type`, `ulocation`) VALUES
(1, 'BDRV239855963085', 'Sajna', '21', 'Female', 'Thekkumuri (ho), Puthanur(po), Mundur, Palakkad', '1234567890', 'IMG-20210103-WA0038.jpg', 'sajnajamal528@gmail.com', 'Sajna123@', '2025-02-08', 'Passenger', 'Palakkad'),
(2, 'BDRV340652617053', 'riya', '25', 'Female', 'Lakshmi house, Palakkad', '1234567890', 'riya.jpg', 'riya123@gmail.com', 'Riya123', '2025-02-09', 'Passenger', 'Palakkad');

-- --------------------------------------------------------

--
-- Table structure for table `payment`
--

CREATE TABLE `payment` (
  `wlt_id` int(11) NOT NULL,
  `Log_Id` varchar(200) NOT NULL,
  `cname` varchar(200) NOT NULL,
  `ccntno` varchar(200) NOT NULL,
  `bname` varchar(200) NOT NULL,
  `frm` varchar(200) NOT NULL,
  `retrun` varchar(200) NOT NULL,
  `amt` varchar(200) NOT NULL,
  `date` date NOT NULL,
  `tme` varchar(200) NOT NULL,
  `status` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `payment`
--

INSERT INTO `payment` (`wlt_id`, `Log_Id`, `cname`, `ccntno`, `bname`, `frm`, `retrun`, `amt`, `date`, `tme`, `status`) VALUES
(1, 'BDRV239855963085', 'Sajna', '1234567890', 'Baghyalakshmi', 'Kottayi junction', 'Stadium', '25', '2025-02-08', '11:12:59 AM', 'Accept'),
(2, 'BDRV239855963085', 'Sajna', '1234567890', 'Sreerama', 'Ayyamkulam', 'Palapotta', '120', '2025-02-10', '01:01:01 PM', 'Pending');

-- --------------------------------------------------------

--
-- Table structure for table `payment_student`
--

CREATE TABLE `payment_student` (
  `wlt_id` int(11) NOT NULL,
  `Log_Id` varchar(200) NOT NULL,
  `cname` varchar(200) NOT NULL,
  `ccntno` varchar(200) NOT NULL,
  `bname` varchar(200) NOT NULL,
  `frm` varchar(200) NOT NULL,
  `retrun` varchar(200) NOT NULL,
  `amt` varchar(200) NOT NULL,
  `date` date NOT NULL,
  `tme` varchar(200) NOT NULL,
  `status` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `payment_student`
--

INSERT INTO `payment_student` (`wlt_id`, `Log_Id`, `cname`, `ccntno`, `bname`, `frm`, `retrun`, `amt`, `date`, `tme`, `status`) VALUES
(1, 'BDRV265800222924', 'Nihala', '9633808289', 'Baghyalakshmi', 'Kottayi junction', 'Odanur', '5', '2025-02-08', '11:02:43 AM', 'Accept');

-- --------------------------------------------------------

--
-- Table structure for table `transfer`
--

CREATE TABLE `transfer` (
  `trnsf_id` int(11) NOT NULL,
  `Log_Id` varchar(200) NOT NULL,
  `tname` varchar(200) NOT NULL,
  `dname` varchar(200) NOT NULL,
  `amt` varchar(200) NOT NULL,
  `date` date NOT NULL,
  `tme` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `vehicle`
--

CREATE TABLE `vehicle` (
  `vh_id` int(11) NOT NULL,
  `Log_Id` varchar(200) NOT NULL,
  `bname` varchar(200) NOT NULL,
  `vno` varchar(200) NOT NULL,
  `vtype` varchar(200) NOT NULL,
  `engno` varchar(200) NOT NULL,
  `vmdl` varchar(200) NOT NULL,
  `vcolor` varchar(200) NOT NULL,
  `cmpny` varchar(200) NOT NULL,
  `tdate` date NOT NULL,
  `oname` varchar(200) NOT NULL,
  `osex` varchar(200) NOT NULL,
  `oage` varchar(200) NOT NULL,
  `oaddrs` text NOT NULL,
  `ocntno` varchar(200) NOT NULL,
  `rdate` date NOT NULL,
  `photo` text NOT NULL,
  `ulocation` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `vehicle`
--

INSERT INTO `vehicle` (`vh_id`, `Log_Id`, `bname`, `vno`, `vtype`, `engno`, `vmdl`, `vcolor`, `cmpny`, `tdate`, `oname`, `osex`, `oage`, `oaddrs`, `ocntno`, `rdate`, `photo`, `ulocation`) VALUES
(1, 'BDRV562825482946', 'Baghyalakshmi', 'KL09AL2717', 'Private', 'KL1E4FGA8GP003666', 'FORCE MOTORS LIMITED/BUS', 'Green', 'RAJAN MOTORS', '2025-07-01', 'RAJAN', 'Male', '45', 'Rajan house, Pudanur (po), Mundur ,Palakkad', '1234567890', '2015-01-27', 'rajan bus.jpg', 'Mundur'),
(2, 'BDRV350479107985', 'Sreerama', 'KL01AV1234', 'Private', '2JECS4305UB999124', 'Private model', 'Blue', 'Rahul Motors', '2026-10-15', 'Rahul', 'Male', '35', 'Kottakkal (ho), Ottapalam, Palakkad', '2345678912', '2020-07-20', 'sreerama.jpg', 'Ottapalam'),
(3, 'BDRV562825482946', 'Gurudevan', 'KL07CP7235', 'Private', '2H2XA59BWDY987665', 'Single decker bus', 'Rose', 'RAJAN MOTORS', '2025-12-20', 'RAJAN', 'Male', '45', 'Rajan house, Pudanur (po), Mundur ,Palakkad', '1234567890', '2019-09-25', 'gurudevan.jpg', 'Mundur');

-- --------------------------------------------------------

--
-- Table structure for table `wallet`
--

CREATE TABLE `wallet` (
  `wlt_id` int(11) NOT NULL,
  `Log_Id` varchar(200) NOT NULL,
  `cntno` varchar(200) NOT NULL,
  `name` varchar(200) NOT NULL,
  `age` varchar(200) NOT NULL,
  `sex` varchar(200) NOT NULL,
  `addr` varchar(200) NOT NULL,
  `email` varchar(200) NOT NULL,
  `waltid` varchar(200) NOT NULL,
  `amt` double NOT NULL,
  `date` date NOT NULL,
  `photo` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `wallet`
--

INSERT INTO `wallet` (`wlt_id`, `Log_Id`, `cntno`, `name`, `age`, `sex`, `addr`, `email`, `waltid`, `amt`, `date`, `photo`) VALUES
(1, 'BDRV239855963085', '1234567890', 'Sajna', '21', 'Female', 'Thekkumuri (ho), Puthanur(po), Mundur, Palakkad', 'sajnajamal528@gmail.com', '512313', 80, '2025-02-08', 'IMG-20210103-WA0038.jpg');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`user_id`);

--
-- Indexes for table `admin_notifications`
--
ALTER TABLE `admin_notifications`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `btimereg`
--
ALTER TABLE `btimereg`
  ADD PRIMARY KEY (`bus_tid`);

--
-- Indexes for table `concession`
--
ALTER TABLE `concession`
  ADD PRIMARY KEY (`stid_id`);

--
-- Indexes for table `conductor`
--
ALTER TABLE `conductor`
  ADD PRIMARY KEY (`cond_id`);

--
-- Indexes for table `deposit`
--
ALTER TABLE `deposit`
  ADD PRIMARY KEY (`wlt_id`);

--
-- Indexes for table `driver`
--
ALTER TABLE `driver`
  ADD PRIMARY KEY (`drv_id`);

--
-- Indexes for table `message`
--
ALTER TABLE `message`
  ADD PRIMARY KEY (`msg_id`);

--
-- Indexes for table `notification`
--
ALTER TABLE `notification`
  ADD PRIMARY KEY (`not_id`);

--
-- Indexes for table `owner`
--
ALTER TABLE `owner`
  ADD PRIMARY KEY (`own_id`);

--
-- Indexes for table `passenger`
--
ALTER TABLE `passenger`
  ADD PRIMARY KEY (`user_id`);

--
-- Indexes for table `payment`
--
ALTER TABLE `payment`
  ADD PRIMARY KEY (`wlt_id`);

--
-- Indexes for table `payment_student`
--
ALTER TABLE `payment_student`
  ADD PRIMARY KEY (`wlt_id`);

--
-- Indexes for table `transfer`
--
ALTER TABLE `transfer`
  ADD PRIMARY KEY (`trnsf_id`);

--
-- Indexes for table `vehicle`
--
ALTER TABLE `vehicle`
  ADD PRIMARY KEY (`vh_id`);

--
-- Indexes for table `wallet`
--
ALTER TABLE `wallet`
  ADD PRIMARY KEY (`wlt_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `user_id` bigint(21) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `admin_notifications`
--
ALTER TABLE `admin_notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `btimereg`
--
ALTER TABLE `btimereg`
  MODIFY `bus_tid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `concession`
--
ALTER TABLE `concession`
  MODIFY `stid_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `conductor`
--
ALTER TABLE `conductor`
  MODIFY `cond_id` bigint(21) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `deposit`
--
ALTER TABLE `deposit`
  MODIFY `wlt_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `driver`
--
ALTER TABLE `driver`
  MODIFY `drv_id` bigint(21) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `message`
--
ALTER TABLE `message`
  MODIFY `msg_id` bigint(21) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notification`
--
ALTER TABLE `notification`
  MODIFY `not_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `owner`
--
ALTER TABLE `owner`
  MODIFY `own_id` bigint(21) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `passenger`
--
ALTER TABLE `passenger`
  MODIFY `user_id` bigint(21) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `payment`
--
ALTER TABLE `payment`
  MODIFY `wlt_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `payment_student`
--
ALTER TABLE `payment_student`
  MODIFY `wlt_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `transfer`
--
ALTER TABLE `transfer`
  MODIFY `trnsf_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `vehicle`
--
ALTER TABLE `vehicle`
  MODIFY `vh_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `wallet`
--
ALTER TABLE `wallet`
  MODIFY `wlt_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
