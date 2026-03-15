<?php
// Pradedame sesiją, kad žinotume ar administratorius prisijungęs
session_start();

// Jei administratorius neprisijungęs, grąžiname į prisijungimo puslapį
if (!isset($_SESSION['admin_id'])) {
    header("Location: prisijungti.html");
    exit();
}

// Prisijungimas prie duomenų bazės
$conn = new mysqli("localhost", "root", "", "RDH");

// Patikriname ar prisijungimas pavyko
if ($conn->connect_error) {
    die("Prisijungti nepavyko");
}

// SQL užklausa paimti pagrindinio puslapio duomenis
// LIMIT 1 naudojamas todėl, kad imam vieną pagrindinio puslapio įrašą
$sql = "SELECT * FROM pagrindinis LIMIT 1";

// Vykdome užklausą
$result = $conn->query($sql);

// Paimame duomenis iš DB kaip masyvą
$row = $result->fetch_assoc();
?>

<!DOCTYPE html>
<html lang="lt">
<head>
    <meta charset="UTF-8">
    <title>Redaguoti pagrindinį puslapį</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="antraste">
    <h1>Redaguoti pagrindinį puslapį</h1>

    <!--
        Forma siunčia duomenis į update_pagrindinis.php
        enctype="multipart/form-data" reikalingas tam,
        kad būtų galima įkelti nuotraukas
    -->
    <form action="update_pagrindinis.php" method="post" enctype="multipart/form-data">

        <h2>Pirmas technikos blokas</h2>

        <!-- Pirmos technikos nuotrauka -->
        Technika 1 nuotrauka:<br>
        <input type="file" name="foto1"><br><br>

        <!-- Pirmos technikos pavadinimas -->
        Technika 1 pavadinimas:<br>
        <input type="text" name="tech_pavadinimas1"
        value="<?php echo $row['tech_pavadinimas1']; ?>"><br><br>

        <!-- Pirmos technikos aprašymas -->
        Aprašymas 1:<br>
        <textarea name="aprasymas1" rows="6" cols="60"><?php echo $row['aprasymas1']; ?></textarea><br><br>


        <h2>Antras technikos blokas</h2>

        <!-- Antros technikos nuotrauka -->
        Technika 2 nuotrauka:<br>
        <input type="file" name="foto2"><br><br>

        <!-- Antros technikos pavadinimas -->
        Technika 2 pavadinimas:<br>
        <input type="text" name="tech_pavadinimas2"
        value="<?php echo $row['tech_pavadinimas2']; ?>"><br><br>

        <!-- Antros technikos aprašymas -->
        Aprašymas 2:<br>
        <textarea name="aprasymas2" rows="6" cols="60"><?php echo $row['aprasymas2']; ?></textarea><br><br>

        <!-- Mygtukas išsaugoti -->
        <input type="submit" class="trinti-btn-green" value="Išsaugoti">

    </form>
    </div>
    <br>
    <a class="trinti-btn-red" href="admin.php">Grįžti į administratoriaus zoną</a>

</body>
</html>