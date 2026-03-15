<?php
// Pradedame sesiją
session_start();

// Jei administratorius neprisijungęs – grąžiname į login puslapį
if (!isset($_SESSION['admin_id'])) {
    header("Location: prisijungti.html");
    exit();
}

// Prisijungiame prie DB
$conn = new mysqli("localhost", "root", "", "RDH");

// Patikriname ar prisijungimas pavyko
if ($conn->connect_error) {
    die("Prisijungti nepavyko");
}

// Paimame duomenis iš formos
$title_pagrindinis = $_POST['title_pagrindinis'];
$title_apie_mus = $_POST['title_apie_mus'];

$header_title = $_POST['header_title'];
$apie_mus_pavadinimas = $_POST['apie_mus_pavadinimas'];

$sukis = $_POST['sukis'];
$kontaktai = $_POST['kontaktai'];
$copy = $_POST['copy'];

$t1 = $_POST['t1'];
$t2 = $_POST['t2'];
$p1 = $_POST['p1'];
$li1 = $_POST['li1'];
$li2 = $_POST['li2'];
$li3 = $_POST['li3'];
$li4 = $_POST['li4'];
$t3 = $_POST['t3'];
$t4 = $_POST['t4'];
$t5 = $_POST['t5'];
$i1 = $_POST['i1'];
$p2 = $_POST['p2'];
$li5 = $_POST['li5'];
$li6 = $_POST['li6'];
$li7 = $_POST['li7'];
$li8 = $_POST['li8'];
$li9 = $_POST['li9'];
$li10 = $_POST['li10'];

// Logotipo apdorojimas
$logo = $_POST['senas_logo'];

if (!empty($_FILES['logo']['name'])) {
    $logo = $_FILES['logo']['name'];
    $tmp = $_FILES['logo']['tmp_name'];
    $kelias = "images/header/" . $logo;

    move_uploaded_file($tmp, $kelias);
}

// Atnaujiname head lentelę
$sql1 = "UPDATE head SET
title_pagrindinis='$title_pagrindinis',
title_apie_mus='$title_apie_mus'
WHERE id=1";

$conn->query($sql1);

// Atnaujiname header lentelę
$sql2 = "UPDATE header SET
title='$header_title',
apie_mus_pavadinimas='$apie_mus_pavadinimas',
logo='$logo'
WHERE id=1";

$conn->query($sql2);

// Atnaujiname footer lentelę
$sql3 = "UPDATE footer SET
sukis='$sukis',
kontaktai='$kontaktai',
copy='$copy'
WHERE id=1";

$conn->query($sql3);

// Atnaujiname apie_mus lentelę
$sql4 = "UPDATE apie_mus SET
t1='$t1',
t2='$t2',
p1='$p1',
li1='$li1',
li2='$li2',
li3='$li3',
li4='$li4',
t3='$t3',
t4='$t4',
t5='$t5',
i1='$i1',
p2='$p2',
li5='$li5',
li6='$li6',
li7='$li7',
li8='$li8',
li9='$li9',
li10='$li10'
WHERE id=1";

$conn->query($sql4);

echo "Svetainės informacija atnaujinta.<br>";
echo "<a href='admin.php'>Grįžti į administratoriaus zoną</a>";
?>