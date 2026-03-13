<?php
error_reporting(E_ALL);
ini_set('display_errors', 1);

// Prisijungimo prie duomenų bazės parametrai
$servername = "localhost";
$username = "root";
$password = "";
$dbname = "RDH"; 

// Sukuriame prisijungimą prie duomenų bazės
$conn = new mysqli($servername, $username, $password, $dbname);

// Patikriname, ar prisijungimas sėkmingas
if ($conn->connect_error) {
    die("Prisijungti nepavyko: " . $conn->connect_error);
}

// SQL užklausa duomenims gauti
// HEAD
$sqlHead = "SELECT * FROM head";
$resultHead = $conn->query($sqlHead);

// Patikriname, ar užklausa sėkminga
if (!$resultHead) {
    die("Head SQL klaida: " . $conn->error);
}
$head = $resultHead->fetch_assoc();

// HEADER
$sqlHeader = "SELECT * FROM header";
$resultHeader = $conn->query($sqlHeader);

// Patikriname, ar užklausa sėkminga
if (!$resultHeader) {
    die("Header SQL klaida: " . $conn->error);
}

$header = $resultHeader->fetch_assoc();

// TANKAI duomenys
$sqlPagrindinis = "SELECT * FROM tankai";
$resultPagrindinis = $conn->query($sqlPagrindinis);

// Patikriname, ar užklausa sėkminga
if (!$resultPagrindinis) {
    die("Pagrindinis SQL klaida: " . $conn->error);
}
$pagrindinis = $resultPagrindinis->fetch_assoc();

// FOOTER
$sqlFooter = "SELECT * FROM footer";
$resultFooter = $conn->query($sqlFooter);

// Patikriname, ar užklausa sėkminga
if (!$resultFooter) {
    die("Footer SQL klaida: " . $conn->error);
}
$footer = $resultFooter->fetch_assoc();

// Uždaryti prisijungimą prie DB
$conn->close();


// Nuskaitome HTML šabloną kaip tekstą
$template = file_get_contents('template.html');

// Patikriname, ar šablonas buvo sėkmingai nuskaitytas
if ($template === false) {
    die("Nepavyko nuskaityti HTML šablono");
}
// Pakeičiame šablono vietas su duomenimis iš duomenų bazės
// HEAD duomenys
$template = str_replace("{{title_tankai}}", $head['title_tankai'], $template);

// HEADER duomenys
$template = str_replace("{{tankai_pavadinimas}}", $header['tankai_pavadinimas'], $template);


// PAGRINDINIS duomenys
$template = str_replace("{{antraste_tekstas}}", $pagrindinis['antraste_tekstas'], $template);
$template = str_replace("{{NATO}}", $pagrindinis['NATO'], $template);
$template = str_replace("{{tech_pavadinimas1}}", $pagrindinis['tech_pavadinimas1'], $template);
$template = str_replace("{{CSTO}}", $pagrindinis['CSTO'], $template);
$template = str_replace("{{tech_pavadinimas2}}", $pagrindinis['tech_pavadinimas2'], $template);

// FOOTER duomenys
$template = str_replace("{{sukis}}", $footer['sukis'], $template);
$template = str_replace("{{kontaktai}}", $footer['kontaktai'], $template);
$template = str_replace("{{copy}}", $footer['copy'], $template);

// Atvaizduojame HTML su įterptais duomenimis
echo $template;
?>