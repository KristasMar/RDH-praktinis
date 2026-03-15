<?php
// Pradedame sesiją
session_start();

// Patikriname ar administratorius prisijungęs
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

// Paimame atsiliepimo ID iš URL
$id = $_GET['id'];

// SQL užklausa ištrinti atsiliepimą
$sql = "DELETE FROM atsiliepimai WHERE id = '$id'";

// Vykdome užklausą
if ($conn->query($sql)) {
    echo "Atsiliepimas ištrintas.<br>";
    echo "<a href='redaguoti_atsiliepimus.php'>Grįžti atgal</a>";
} else {
    echo "Klaida trinant atsiliepimą";
}

$conn->close();
?>