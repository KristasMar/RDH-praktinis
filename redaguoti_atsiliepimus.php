<?php
// Pradedame sesiją
session_start();

// Patikriname ar administratorius prisijungęs
if (!isset($_SESSION['admin_id'])) {
    header("Location: prisijungti.html");
    exit();
}

// Rodome klaidas, kad būtų lengviau testuoti
error_reporting(E_ALL);
ini_set('display_errors', 1);

// Prisijungimas prie duomenų bazės
$conn = new mysqli("localhost", "root", "", "RDH");

// Patikriname ar prisijungimas pavyko
if ($conn->connect_error) {
    die("Prisijungti nepavyko");
}

// SQL užklausa paimti visus atsiliepimus
$sql = "SELECT * FROM atsiliepimai ORDER BY id DESC";

// Vykdome užklausą
$result = $conn->query($sql);
?>

<!DOCTYPE html>
<html lang="lt">
<head>
    <meta charset="UTF-8">
    <title>Redaguoti atsiliepimus</title>
</head>
<body>

    <h1>Atsiliepimų valdymas</h1>

    <a href="admin.php">Grįžti į administratoriaus zoną</a>
    <br><br>

    <?php
    // Tikriname ar yra bent vienas atsiliepimas
    if ($result->num_rows > 0) {

        // Einame per visus atsiliepimus
        while ($row = $result->fetch_assoc()) {
            ?>

            <div style="border:1px solid black; padding:15px; margin-bottom:15px;">

                <p><strong>ID:</strong> <?php echo $row['id']; ?></p>
                <p><strong>Vardas:</strong> <?php echo $row['vardas']; ?></p>
                <p><strong>Pavardė:</strong> <?php echo $row['pavarde']; ?></p>
                <p><strong>El. paštas:</strong> <?php echo $row['email']; ?></p>
                <p><strong>Telefonas:</strong> <?php echo $row['tel']; ?></p>
                <p><strong>Vertinimas:</strong> <?php echo $row['vertinimas']; ?></p>
                <p><strong>Komentarai:</strong> <?php echo $row['komentarai']; ?></p>

                <!-- Nuoroda į trynimo failą -->
                <a href="trinti_atsiliepima.php?id=<?php echo $row['id']; ?>" 
                   onclick="return confirm('Ar tikrai norite ištrinti šį atsiliepimą?');">
                   Trinti
                </a>

            </div>

            <?php
        }

    } else {
        echo "Atsiliepimų nėra.";
    }
    ?>

</body>
</html>