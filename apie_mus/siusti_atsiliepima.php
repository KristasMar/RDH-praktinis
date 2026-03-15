<?php
// Rodome klaidas, kad būtų lengviau testuoti
error_reporting(E_ALL);
ini_set('display_errors', 1);

// Prisijungimas prie duomenų bazės
$conn = new mysqli("localhost", "root", "", "RDH");

// Patikriname ar prisijungimas pavyko
if ($conn->connect_error) {
    die("Prisijungti nepavyko");
}

// Paimame duomenis iš formos
$vardas = $_POST['vardas'];
$pavarde = $_POST['pavarde'];
$email = $_POST['email'];
$tel = $_POST['tel'];
$vertinimas = $_POST['vertinimas'];
$komentarai = $_POST['komentarai'];

// SQL užklausa įrašyti duomenis į lentelę atsiliepimai
$sql = "INSERT INTO atsiliepimai
(vardas, pavarde, email, tel, vertinimas, komentarai)
VALUES
('$vardas', '$pavarde', '$email', '$tel', '$vertinimas', '$komentarai')";

// Vykdome užklausą
$result = $conn->query($sql);

$conn->close();
?>

<!DOCTYPE html>
<html lang="lt">
<head>
<meta charset="UTF-8">
<title>Atsiliepimas</title>

<!-- ČIA įdedamas CSS -->
<link rel="stylesheet" href="../admin/style.css">

</head>
<body>

<div class="admin-kortele-siusti">

<?php
if ($result) {
    echo "<h2>Atsiliepimas sėkmingai išsiųstas</h2>";
    echo "<a class='trinti-btn-green' href='index.php'>Grįžti į puslapį</a>";
} else {
    echo "<h2>Klaida įrašant duomenis</h2>";
}
?>

</div>

</body>
</html>