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
if ($conn->query($sql)) {
    echo "Atsiliepimas sėkmingai išsiųstas.<br>";
    echo "<a href='index.php'>Grįžti atgal</a>";
} else {
    echo "Klaida įrašant duomenis";
}

$conn->close();
?>