<?php
session_start();

if (!isset($_SESSION['admin_id'])) {
    header("Location: prisijungti.html");
    exit();
}
?>
<!DOCTYPE html>
<html lang="lt">
<head>
    <meta charset="UTF-8">
    <title>Admin zona</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <h1 class="antraste">Administratoriaus zona</h1>
    <p class="antraste">Sveikas, <?php echo htmlspecialchars($_SESSION['admin_vardas']); ?>!</p>

    <ul>
        <li><a class="trinti-btn-green" href="redaguoti_pagrindini.php">Redaguoti pagrindinio puslaio naujienas</a></li>
        <li><a class="trinti-btn-green" href="redaguoti_info.php">Redaguoti svetainės informaciją</a></li>
        <li><a class="trinti-btn-green" href="redaguoti_atsiliepimus.php">Valdyti atsiliepimus</a></li>
        <li><a class="trinti-btn-red" href="logout.php">Atsijungti</a></li>
    </ul>
</body>
</html>