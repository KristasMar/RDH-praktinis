-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Mar 12, 2026 at 11:39 PM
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
-- Table structure for table `head`
--

CREATE TABLE `head` (
  `id` int(11) NOT NULL,
  `title_pagrindinis` varchar(200) NOT NULL,
  `title_tankai` varchar(200) NOT NULL,
  `title_leopard_2a6` varchar(200) NOT NULL,
  `title_galerija` varchar(200) NOT NULL,
  `title_apie_mus` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `head`
--

INSERT INTO `head` (`id`, `title_pagrindinis`, `title_tankai`, `title_leopard_2a6`, `title_galerija`, `title_apie_mus`) VALUES
(1, 'RECCE DEFENCE HUB', 'Tankai | Karinę techniką pristato Recce Defense Hub', 'Leopard 2A6 – moderniausias NATO tankas | Karinę techniką pristato Recce Defense Hub', 'Karinės technikos galerija | Pristato Recce Defense Hub', 'Apie Recce Defense Hub');

-- --------------------------------------------------------

--
-- Table structure for table `header`
--

CREATE TABLE `header` (
  `id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `RDH1` varchar(100) NOT NULL,
  `RDH2` varchar(100) NOT NULL,
  `RDH3` varchar(100) NOT NULL,
  `tankai_pavadinimas` varchar(100) NOT NULL,
  `leopard_2a6_pavadinimas` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `header`
--

INSERT INTO `header` (`id`, `title`, `RDH1`, `RDH2`, `RDH3`, `tankai_pavadinimas`, `leopard_2a6_pavadinimas`) VALUES
(1, 'RECCE DEFENCE HUB', 'RECCE', 'DEFENCE', 'HUB', 'TANKAI', 'LEOPARD 2A6');

-- --------------------------------------------------------

--
-- Table structure for table `leopard_2a6`
--

CREATE TABLE `leopard_2a6` (
  `id` int(11) NOT NULL,
  `NATO` varchar(100) NOT NULL,
  `antraste_tekstas` text NOT NULL,
  `igula` int(11) DEFAULT NULL,
  `eksploatuojamas_nuo` year(4) DEFAULT NULL,
  `eksploatacija_baigta` varchar(50) DEFAULT NULL,
  `amfibinis` varchar(20) DEFAULT NULL,
  `kuras` varchar(50) DEFAULT NULL,
  `galia` varchar(50) DEFAULT NULL,
  `didz_greitis` varchar(50) DEFAULT NULL,
  `veikimo_nuotolis` varchar(50) DEFAULT NULL,
  `aukstis` varchar(50) DEFAULT NULL,
  `ilgis` varchar(50) DEFAULT NULL,
  `svoris` varchar(50) DEFAULT NULL,
  `plotis` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `leopard_2a6`
--

INSERT INTO `leopard_2a6` (`id`, `NATO`, `antraste_tekstas`, `igula`, `eksploatuojamas_nuo`, `eksploatacija_baigta`, `amfibinis`, `kuras`, `galia`, `didz_greitis`, `veikimo_nuotolis`, `aukstis`, `ilgis`, `svoris`, `plotis`) VALUES
(2, 'NATO', '„Leopard 2A6“ buvo vienas didžiausių „Leopard 2“ serijos modernizavimo šuolių. Jis turi naujus kompozicinius šarvus aplink bokštelį, įskaitant galimybę pridėti ERA. Tankas dabar turi naujesnę, didesnę 120 mm L/55 patranką, todėl tai yra galingiausia patranka iš NATO tankų, pasižyminti dideliu tikslumu ir galia.', 4, '2003', 'Naudojama', 'Ne', 'Dyzelinas', '780 AG', '68 km/val.', '480–550 km', '2,23 m', '9,54 m', '41 t', '3,59 m');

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

-- --------------------------------------------------------

--
-- Table structure for table `tankai`
--

CREATE TABLE `tankai` (
  `id` int(11) NOT NULL,
  `antraste_tekstas` text NOT NULL,
  `NATO` varchar(100) NOT NULL,
  `tech_pavadinimas1` varchar(100) NOT NULL,
  `CSTO` varchar(100) NOT NULL,
  `tech_pavadinimas2` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tankai`
--

INSERT INTO `tankai` (`id`, `antraste_tekstas`, `NATO`, `tech_pavadinimas1`, `CSTO`, `tech_pavadinimas2`) VALUES
(1, 'Tankai – tai sunkiai šarvuota kovos technika, skirta pėstininkų ir kitų šarvuotų taikinių naikinimui, \r\n			gynybos pralaužimui ir puolimo operacijoms. Jie pasižymi stipria šarvų apsauga, galinga patranka ir vikšrine važiuokle, \r\n			leidžiančia judėti įvairiomis vietovėmis. Tankai yra pagrindinė sausumos pajėgų smogiamoji jėga šiuolaikiniuose kariniuose veiksmuose.', 'NATO', 'LEOPARD 2A6', 'CSTO', 'T-90M');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `footer`
--
ALTER TABLE `footer`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `head`
--
ALTER TABLE `head`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `header`
--
ALTER TABLE `header`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `leopard_2a6`
--
ALTER TABLE `leopard_2a6`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pagrindinis`
--
ALTER TABLE `pagrindinis`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tankai`
--
ALTER TABLE `tankai`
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
-- AUTO_INCREMENT for table `head`
--
ALTER TABLE `head`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `header`
--
ALTER TABLE `header`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `leopard_2a6`
--
ALTER TABLE `leopard_2a6`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `pagrindinis`
--
ALTER TABLE `pagrindinis`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tankai`
--
ALTER TABLE `tankai`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
