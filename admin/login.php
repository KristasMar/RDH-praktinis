<?php
error_reporting(E_ALL);
ini_set('display_errors', 1);

session_start();

// Prisijungimas prie DB
$conn = new mysqli("localhost", "root", "", "RDH");

if ($conn->connect_error) {
    die("Prisijungti nepavyko");
}

// Duomenys iš formos
$v = $_POST['vartotojo_vardas'];
$s = $_POST['slaptazodis'];

// Užklausa
$sql = "SELECT * FROM admin WHERE vartotojo_vardas='$v'";
$result = $conn->query($sql);

// Ar vartotojas rastas
if ($result->num_rows == 0) {
    echo "Tokio vartotojo nėra";
} else {

    $admin = $result->fetch_assoc();

    // slaptažodžio tikrinimas
    if (password_verify($s, $admin['slaptazodis'])) {

        $_SESSION['admin_id'] = $admin['id'];
        $_SESSION['admin_vardas'] = $admin['vartotojo_vardas'];

        header("Location: admin.php");
        exit();

    } else {
        echo "Neteisingas slaptažodis";
    }
}
?>