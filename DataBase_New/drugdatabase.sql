-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 22, 2023 at 04:40 AM
-- Server version: 10.4.27-MariaDB
-- PHP Version: 7.4.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `drugdatabase`
--

DELIMITER $$
--
-- Procedures
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `getorders` (IN `param1` VARCHAR(20))   BEGIN
   SELECT * FROM orders WHERE uid=param1;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `getsellerorders` (IN `param1` VARCHAR(20))   BEGIN
    SELECT *  FROM orders where sid=param1;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `uid` varchar(20) NOT NULL,
  `pass` varchar(20) DEFAULT NULL,
  `fname` varchar(15) DEFAULT NULL,
  `lname` varchar(15) DEFAULT NULL,
  `email` varchar(30) DEFAULT NULL,
  `address` varchar(128) DEFAULT NULL,
  `phno` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`uid`, `pass`, `fname`, `lname`, `email`, `address`, `phno`) VALUES
('1', 'indi', 'indi', 'indi', 'indi@gmail.com', 'mumbai city', 9345612345);

-- --------------------------------------------------------

--
-- Table structure for table `inventory`
--

CREATE TABLE `inventory` (
  `pid` varchar(15) NOT NULL,
  `pname` varchar(20) DEFAULT NULL,
  `quantity` int(10) UNSIGNED DEFAULT NULL,
  `sid` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `inventory`
--

INSERT INTO `inventory` (`pid`, `pname`, `quantity`, `sid`) VALUES
('1111', 'crocin', 1098, '1');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `oid` int(11) NOT NULL,
  `pid` varchar(15) DEFAULT NULL,
  `sid` varchar(15) DEFAULT NULL,
  `uid` varchar(15) DEFAULT NULL,
  `orderdatetime` datetime DEFAULT NULL,
  `quantity` int(10) UNSIGNED DEFAULT NULL,
  `price` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`oid`, `pid`, `sid`, `uid`, `orderdatetime`, `quantity`, `price`) VALUES
(1000, '1111', '1', '1', '2023-05-21 20:00:49', 2, 2000);

--
-- Triggers `orders`
--
DELIMITER $$
CREATE TRIGGER `inventorytrigger` AFTER INSERT ON `orders` FOR EACH ROW begin

DECLARE qnty int;
DECLARE productid varchar(20);

SELECT   pid INTO productid
FROM      orders
ORDER BY  oid DESC
LIMIT     1;

SELECT   quantity INTO qnty 
FROM      orders
ORDER BY  oid DESC
LIMIT     1;

UPDATE inventory
SET quantity=quantity-qnty
WHERE pid=productid;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `updatetime` BEFORE INSERT ON `orders` FOR EACH ROW BEGIN
    SET NEW.orderdatetime = NOW();
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `pid` varchar(15) NOT NULL,
  `pname` varchar(20) DEFAULT NULL,
  `manufacturer` varchar(20) DEFAULT NULL,
  `mfg` date DEFAULT NULL,
  `exp` date DEFAULT NULL,
  `price` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`pid`, `pname`, `manufacturer`, `mfg`, `exp`, `price`) VALUES
('1111', 'crocin', 'zandu', '2020-11-23', '2024-01-23', 1000);

-- --------------------------------------------------------

--
-- Table structure for table `seller`
--

CREATE TABLE `seller` (
  `sid` varchar(15) NOT NULL,
  `sname` varchar(20) DEFAULT NULL,
  `pass` varchar(20) DEFAULT NULL,
  `address` varchar(128) DEFAULT NULL,
  `phno` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `seller`
--

INSERT INTO `seller` (`sid`, `sname`, `pass`, `address`, `phno`) VALUES
('1', 'raju', 'raju', 'mp nagar', 8834512345);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`uid`);

--
-- Indexes for table `inventory`
--
ALTER TABLE `inventory`
  ADD PRIMARY KEY (`pid`,`sid`),
  ADD KEY `fk02` (`pname`),
  ADD KEY `fk03` (`sid`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`oid`),
  ADD KEY `fk04` (`pid`),
  ADD KEY `fk05` (`sid`),
  ADD KEY `fk06` (`uid`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`pid`),
  ADD UNIQUE KEY `pname` (`pname`);

--
-- Indexes for table `seller`
--
ALTER TABLE `seller`
  ADD PRIMARY KEY (`sid`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `oid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1001;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `inventory`
--
ALTER TABLE `inventory`
  ADD CONSTRAINT `fk01` FOREIGN KEY (`pid`) REFERENCES `product` (`pid`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk02` FOREIGN KEY (`pname`) REFERENCES `product` (`pname`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk03` FOREIGN KEY (`sid`) REFERENCES `seller` (`sid`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk04` FOREIGN KEY (`pid`) REFERENCES `product` (`pid`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk05` FOREIGN KEY (`sid`) REFERENCES `seller` (`sid`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk06` FOREIGN KEY (`uid`) REFERENCES `customer` (`uid`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
