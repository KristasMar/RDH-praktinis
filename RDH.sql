-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Mar 15, 2026 at 10:43 AM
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
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `vartotojo_vardas` varchar(200) NOT NULL,
  `slaptazodis` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `vartotojo_vardas`, `slaptazodis`) VALUES
(1, 'admin', '$2y$10$OOVD/7Sp8wa4dG3o/9dcCe1gtN1oImMPeHh0nbSDCfwNoREABJcky');

-- --------------------------------------------------------

--
-- Table structure for table `apie_mus`
--

CREATE TABLE `apie_mus` (
  `id` int(11) NOT NULL,
  `t1` text NOT NULL,
  `t2` text NOT NULL,
  `p1` varchar(200) NOT NULL,
  `li1` varchar(200) NOT NULL,
  `li2` varchar(200) NOT NULL,
  `li3` varchar(200) NOT NULL,
  `li4` varchar(200) NOT NULL,
  `t3` text NOT NULL,
  `t4` text NOT NULL,
  `t5` text NOT NULL,
  `i1` varchar(100) NOT NULL,
  `p2` varchar(200) NOT NULL,
  `li5` varchar(200) NOT NULL,
  `li6` varchar(200) NOT NULL,
  `li7` varchar(200) NOT NULL,
  `li8` varchar(200) NOT NULL,
  `li9` varchar(200) NOT NULL,
  `li10` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `apie_mus`
--

INSERT INTO `apie_mus` (`id`, `t1`, `t2`, `p1`, `li1`, `li2`, `li3`, `li4`, `t3`, `t4`, `t5`, `i1`, `p2`, `li5`, `li6`, `li7`, `li8`, `li9`, `li10`) VALUES
(1, 'Recce Defense Hub – tai edukacinė ir duomenimis paremta platforma, skirta padėti kariams ir gynybos specialistams susipažinti su šiuolaikine karine technika bei jos panaudojimu įvairiomis kovos sąlygomis.', 'Mūsų misija – rengti ir mokyti karius, kad jie gebėtų atpažinti, suprasti ir vertinti įvairių tipų karinę techniką – nuo tankų ir pėstininkų kovos mašinų iki artilerijos bei oro gynybos sistemų.', 'Šioje platformoje galima:', 'Susipažinti su išsamiais karinės technikos duomenimis ir vizualizacijomis.', 'Sužinoti apie technikos taikymą realiuose konfliktuose.', 'Atlikti palyginimus tarp NATO ir CSTO sistemų.', 'Spręsti interaktyvius testus ir užduotis, leidžiančius pasitikrinti bei tobulinti žinias.', 'Recce Defense Hub jungia tikrus techninius duomenis, analizes ir vizualines simuliacijas, kad sukurtų realistišką mokymosi patirtį kariams ir gynybos srities entuziastams.', 'Tai ne tik informacinė svetainė – tai mokymosi aplinka, padedanti lavinti situacinį suvokimą ir technikos atpažinimo gebėjimus įvairiomis sąlygomis.', 'Dėl bendradarbiavimo, grįžtamojo ryšio ar mokymų galite kreiptis el. paštu:', 'info@RDH.com', 'Temos, kurias apimame', 'Tankai (MBT)', 'Pėstininkų kovos mašinos (IFV / APC)', 'Artilerija ir raketų sistemos (MLRS)', 'Oro gynyba (SHORAD / IADS)', 'Bepiločiai (UAV/UGV) ir anti-drone priemonės', 'Logistika, remontas ir aprūpinimas');

-- --------------------------------------------------------

--
-- Table structure for table `atsiliepimai`
--

CREATE TABLE `atsiliepimai` (
  `id` int(11) NOT NULL,
  `vardas` varchar(200) NOT NULL,
  `pavarde` varchar(200) NOT NULL,
  `email` varchar(200) NOT NULL,
  `tel` varchar(100) NOT NULL,
  `vertinimas` varchar(20) NOT NULL,
  `komentarai` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `atsiliepimai`
--

INSERT INTO `atsiliepimai` (`id`, `vardas`, `pavarde`, `email`, `tel`, `vertinimas`, `komentarai`) VALUES
(2, 'Tomas', 'Tomas', 't@t.com', '+37086662345', 'gerai', 'sdsdsadasd'),
(10, 'Tomas', 'Tomas', 't@t.com', '+37086662345', 'gerai', 'SDSDSADASD');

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
(1, 'Recce Defense Hub — pristato šiandieniniuose konfliktuose naudojamą karinę techniką.', 'Kontaktai: info@RDH.com', '© 2026 Recce Defense Hub');

-- --------------------------------------------------------

--
-- Table structure for table `galerija`
--

CREATE TABLE `galerija` (
  `id` int(11) NOT NULL,
  `p1` varchar(100) NOT NULL,
  `p2` varchar(100) NOT NULL,
  `p3` varchar(100) NOT NULL,
  `p4` varchar(100) NOT NULL,
  `p5` varchar(100) NOT NULL,
  `p6` varchar(100) NOT NULL,
  `p7` varchar(100) NOT NULL,
  `p8` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `galerija`
--

INSERT INTO `galerija` (`id`, `p1`, `p2`, `p3`, `p4`, `p5`, `p6`, `p7`, `p8`) VALUES
(1, 'MI-28N', 'AH-64', 'BOXER', 'AH-64', 'BTR-80A', '2S19', 'D-20', 'AH-64');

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
  `leopard_2a6_pavadinimas` varchar(100) NOT NULL,
  `galerija_pavadinimas` varchar(100) NOT NULL,
  `apie_mus_pavadinimas` varchar(100) NOT NULL,
  `logo` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `header`
--

INSERT INTO `header` (`id`, `title`, `RDH1`, `RDH2`, `RDH3`, `tankai_pavadinimas`, `leopard_2a6_pavadinimas`, `galerija_pavadinimas`, `apie_mus_pavadinimas`, `logo`) VALUES
(1, 'RECCE DEFENCE HUB', 'RECCE', 'DEFENCE', 'HUB', 'TANKAI', 'LEOPARD 2A6', 'GALERIJA', 'APIE MUS', 'Pgr_logo.png');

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
  `antraste_tekstas` varchar(200) NOT NULL,
  `foto1` varchar(200) NOT NULL,
  `foto2` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pagrindinis`
--

INSERT INTO `pagrindinis` (`id`, `tech_pavadinimas1`, `aprasymas1`, `tech_pavadinimas2`, `aprasymas2`, `daugiau`, `RDH_aprasymas`, `antraste_tekstas`, `foto1`, `foto2`) VALUES
(1, 'LEOPARD 2A6', '„Leopard 2A6“ buvo vienas didžiausių „Leopard 2“ serijos modernizavimo šuolių – jis turi naujus kompozicinius šarvus aplink bokštelį, įskaitant galimybę pridėti ERA....', 'BTR - 80A', 'BTR-80A — tai patobulintas BTR-80, aprūpintas BPPU bokštu ir sustiprintas 30 mm patranka; tai padidina įprasto BTR-80 kovinį pajėgumą.', 'Sužinoti daugiau', 'Recce Defense Hub - tai edukacinė ir duomenimis paremta platforma, skirta padėti kariams ir gynybos specialistams susipažinti su šiuolaikine karine technika bei jos panaudojimu įvairiomis kovos sąlygomis.', 'Tyrinėkite karinių technologijų pasaulį', '', 'BTR-80A.png');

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
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `apie_mus`
--
ALTER TABLE `apie_mus`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `atsiliepimai`
--
ALTER TABLE `atsiliepimai`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `footer`
--
ALTER TABLE `footer`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `galerija`
--
ALTER TABLE `galerija`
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
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `apie_mus`
--
ALTER TABLE `apie_mus`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `atsiliepimai`
--
ALTER TABLE `atsiliepimai`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `footer`
--
ALTER TABLE `footer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `galerija`
--
ALTER TABLE `galerija`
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
