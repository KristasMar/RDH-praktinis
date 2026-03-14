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
</head>
<body>
    <h1>Administratoriaus zona</h1>
    <p>Sveikas, <?php echo htmlspecialchars($_SESSION['admin_vardas']); ?>!</p>

    <ul>
        <li><a href="redaguoti_pagrindini.php">Redaguoti pagrindinio puslaio naujienas</a></li>
        <li><a href="redaguoti_info.php">Redaguoti svetainės informaciją</a></li>
        <li><a href="redaguoti_atsiliepimus.php">Valdyti atsiliepimus</a></li>
        <li><a href="logout.php">Atsijungti</a></li>
    </ul>
</body>
</html>