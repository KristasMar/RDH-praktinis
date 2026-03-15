<?php
session_start();

$conn = new mysqli("localhost", "root", "", "RDH");

// paimame tekstus
$tech1 = $_POST['tech_pavadinimas1'];
$apr1 = $_POST['aprasymas1'];

$tech2 = $_POST['tech_pavadinimas2'];
$apr2 = $_POST['aprasymas2'];

// nuotraukų įkėlimas
$foto1 = $_FILES['foto1']['name'];
$tmp1 = $_FILES['foto1']['tmp_name'];

$foto2 = $_FILES['foto2']['name'];
$tmp2 = $_FILES['foto2']['tmp_name'];

// kur saugoti
$kelias1 = "./images/header/" . $foto1;
$kelias2 = "./images/header/" . $foto2;

// perkeliame failus į serverį
move_uploaded_file($tmp1, $kelias1);
move_uploaded_file($tmp2, $kelias2);

// SQL atnaujinimas
$sql = "UPDATE pagrindinis SET
tech_pavadinimas1='$tech1',
aprasymas1='$apr1',
tech_pavadinimas2='$tech2',
aprasymas2='$apr2',
foto1='$foto1',
foto2='$foto2'
WHERE id=1";

// Vykdome SQL
if ($conn->query($sql)) {

    // Jei pavyko – parodome žinutę
    echo "Pakeitimai išsaugoti <br>";

    // Nuoroda grįžti į admin zoną
    echo "<a href='admin.php'>Grįžti į admin zoną</a>";

} else {

    // Jei nepavyko – rodome klaidą
    echo "SQL klaida";
}
?>