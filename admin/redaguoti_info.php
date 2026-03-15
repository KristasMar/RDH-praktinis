<?php
// Pradedame sesiją
session_start();

// Jei administratorius neprisijungęs – grąžiname į prisijungimo puslapį
if (!isset($_SESSION['admin_id'])) {
    header("Location: prisijungti.html");
    exit();
}

// Prisijungimas prie DB
$conn = new mysqli("localhost", "root", "", "RDH");

// Patikriname ar prisijungimas pavyko
if ($conn->connect_error) {
    die("Prisijungti nepavyko");
}

// Paimame duomenis iš head lentelės
$resultHead = $conn->query("SELECT * FROM head LIMIT 1");
$head = $resultHead->fetch_assoc();

// Paimame duomenis iš header lentelės
$resultHeader = $conn->query("SELECT * FROM header LIMIT 1");
$header = $resultHeader->fetch_assoc();

// Paimame duomenis iš footer lentelės
$resultFooter = $conn->query("SELECT * FROM footer LIMIT 1");
$footer = $resultFooter->fetch_assoc();

// Paimame duomenis iš apie_mus lentelės
$resultApie = $conn->query("SELECT * FROM apie_mus LIMIT 1");
$apie = $resultApie->fetch_assoc();
?>

<!DOCTYPE html>
<html lang="lt">
<head>
    <meta charset="UTF-8">
    <title>Redaguoti svetainės informaciją</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="antraste">
    <h1>Redaguoti svetainės informaciją</h1>

    <!-- Forma siunčia duomenis į update_info.php -->
    <form action="update_info.php" method="post" enctype="multipart/form-data">

        <h2>Svetainės pavadinimai</h2>

        Svetainės pavadinimas (head):<br>
        <input type="text" name="title_pagrindinis" value="<?php echo $head['title_pagrindinis']; ?>"><br><br>

        Apie mus puslapio title:<br>
        <input type="text" name="title_apie_mus" value="<?php echo $head['title_apie_mus']; ?>"><br><br>

        Įmonės pavadinimas header dalyje:<br>
        <input type="text" name="header_title" value="<?php echo $header['title']; ?>"><br><br>

        Apie mus antraštė header dalyje:<br>
        <input type="text" name="apie_mus_pavadinimas" value="<?php echo $header['apie_mus_pavadinimas']; ?>"><br><br>

        <h2>Logotipas</h2>

        Naujas logotipas:<br>
        <input type="file" name="logo"><br><br>

        Dabartinis logotipas failo pavadinimu:<br>
        <input type="text" name="senas_logo" value="<?php echo $header['logo']; ?>" readonly><br><br>

        <h2>Footer informacija</h2>

        Footer šūkis:<br>
        <textarea name="sukis" rows="4" cols="70"><?php echo $footer['sukis']; ?></textarea><br><br>

        Footer kontaktai:<br>
        <input type="text" name="kontaktai" value="<?php echo $footer['kontaktai']; ?>"><br><br>

        Footer copyright:<br>
        <input type="text" name="copy" value="<?php echo $footer['copy']; ?>"><br><br>

        <h2>Apie mus informacija</h2>

        Tekstas 1:<br>
        <textarea name="t1" rows="5" cols="70"><?php echo $apie['t1']; ?></textarea><br><br>

        Tekstas 2:<br>
        <textarea name="t2" rows="5" cols="70"><?php echo $apie['t2']; ?></textarea><br><br>

        Paantraštė 1:<br>
        <input type="text" name="p1" value="<?php echo $apie['p1']; ?>"><br><br>

        Sąrašo punktas 1:<br>
        <input type="text" name="li1" value="<?php echo $apie['li1']; ?>"><br><br>

        Sąrašo punktas 2:<br>
        <input type="text" name="li2" value="<?php echo $apie['li2']; ?>"><br><br>

        Sąrašo punktas 3:<br>
        <input type="text" name="li3" value="<?php echo $apie['li3']; ?>"><br><br>

        Sąrašo punktas 4:<br>
        <input type="text" name="li4" value="<?php echo $apie['li4']; ?>"><br><br>

        Tekstas 3:<br>
        <textarea name="t3" rows="5" cols="70"><?php echo $apie['t3']; ?></textarea><br><br>

        Tekstas 4:<br>
        <textarea name="t4" rows="5" cols="70"><?php echo $apie['t4']; ?></textarea><br><br>

        Kontaktinis tekstas:<br>
        <textarea name="t5" rows="3" cols="70"><?php echo $apie['t5']; ?></textarea><br><br>

        El. paštas:<br>
        <input type="text" name="i1" value="<?php echo $apie['i1']; ?>"><br><br>

        Paantraštė 2:<br>
        <input type="text" name="p2" value="<?php echo $apie['p2']; ?>"><br><br>

        Sąrašo punktas 5:<br>
        <input type="text" name="li5" value="<?php echo $apie['li5']; ?>"><br><br>

        Sąrašo punktas 6:<br>
        <input type="text" name="li6" value="<?php echo $apie['li6']; ?>"><br><br>

        Sąrašo punktas 7:<br>
        <input type="text" name="li7" value="<?php echo $apie['li7']; ?>"><br><br>

        Sąrašo punktas 8:<br>
        <input type="text" name="li8" value="<?php echo $apie['li8']; ?>"><br><br>

        Sąrašo punktas 9:<br>
        <input type="text" name="li9" value="<?php echo $apie['li9']; ?>"><br><br>

        Sąrašo punktas 10:<br>
        <input type="text" name="li10" value="<?php echo $apie['li10']; ?>"><br><br>

        <input class="trinti-btn-green" type="submit" value="Išsaugoti">

    </form>
    </div>
    <br>
    <a class="trinti-btn-red" href="admin.php">Grįžti į administratoriaus zoną</a>

</body>
</html>