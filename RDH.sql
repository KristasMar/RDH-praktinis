-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Mar 12, 2026 at 09:26 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `RDH`
--

-- --------------------------------------------------------

--
-- Table structure for table `footer`
--

CREATE TABLE `footer` (
  `id` int(11) NOT NULL,
  `sukis` varchar(200) NOT NULL,
  `kontaktai` varchar(200) NOT NULL,
  `copy` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `footer`
--

INSERT INTO `footer` (`id`, `sukis`, `kontaktai`, `copy`) VALUES
(1, 'Recce Defense Hub — pristato šiandieniniuose konfliktuose naudojamą karinę techniką.', 'Kontaktai: info@RDH.com<', '© 2025 Recce Defense Hub');

-- --------------------------------------------------------

--
-- Table structure for table `header`
--

CREATE TABLE `header` (
  `id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `RDH1` varchar(100) NOT NULL,
  `RDH2` varchar(100) NOT NULL,
  `RDH3` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `header`
--

INSERT INTO `header` (`id`, `title`, `RDH1`, `RDH2`, `RDH3`) VALUES
(1, 'RECCE DEFENCE HUB', 'RECCE', 'DEFENCE', 'HUB');

-- --------------------------------------------------------

--
-- Table structure for table `pagrindinis`
--

CREATE TABLE `pagrindinis` (
  `id` int(11) NOT NULL,
  `tech_pavadinimas1` varchar(100) NOT NULL,
  `aprasymas1` text NOT NULL,
  `tech_pavadinimas2` varchar(100) NOT NULL,
  `aprasymas2` text NOT NULL,
  `daugiau` varchar(100) NOT NULL,
  `RDH_aprasymas` text NOT NULL,
  `antraste_tekstas` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pagrindinis`
--

INSERT INTO `pagrindinis` (`id`, `tech_pavadinimas1`, `aprasymas1`, `tech_pavadinimas2`, `aprasymas2`, `daugiau`, `RDH_aprasymas`, `antraste_tekstas`) VALUES
(1, 'LEOPARD 2A6', '„Leopard 2A6“ buvo vienas didžiausių „Leopard 2“ serijos modernizavimo šuolių – jis turi naujus kompozicinius šarvus aplink bokštelį, įskaitant galimybę pridėti ERA....', 'BTR - 80A', 'BTR-80A — tai patobulintas BTR-80, aprūpintas BPPU bokštu ir sustiprintas 30 mm patranka; tai padidina įprasto BTR-80 kovinį pajėgumą.', 'Sužinoti daugiau', 'Recce Defense Hub - tai edukacinė ir duomenimis paremta platforma, skirta padėti kariams ir gynybos specialistams susipažinti su šiuolaikine karine technika bei jos panaudojimu įvairiomis kovos sąlygomis.', 'Tyrinėkite karinių technologijų pasaulį');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `footer`
--
ALTER TABLE `footer`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `header`
--
ALTER TABLE `header`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pagrindinis`
--
ALTER TABLE `pagrindinis`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `footer`
--
ALTER TABLE `footer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `header`
--
ALTER TABLE `header`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pagrindinis`
--
ALTER TABLE `pagrindinis`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
