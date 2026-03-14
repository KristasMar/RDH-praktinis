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

// PAGRINDINIS
$sqlPagrindinis = "SELECT * FROM apie_mus";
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
$template = str_replace("{{title_apie_mus}}", $head['title_pagrindinis'], $template);

// HEADER duomenys
$template = str_replace("{{apie_mus_pavadinimas}}", $header['apie_mus_pavadinimas'], $template);
$template = str_replace("{{logo}}", $header['logo'], $template);


// PAGRINDINIS duomenys
$template = str_replace("{{t1}}", $pagrindinis['t1'], $template);
$template = str_replace("{{t2}}", $pagrindinis['t2'], $template);
$template = str_replace("{{p1}}", $pagrindinis['p1'], $template);
$template = str_replace("{{li1}}", $pagrindinis['li1'], $template);
$template = str_replace("{{li2}}", $pagrindinis['li2'], $template);
$template = str_replace("{{li3}}", $pagrindinis['li3'], $template);
$template = str_replace("{{li4}}", $pagrindinis['li4'], $template);
$template = str_replace("{{t3}}", $pagrindinis['t3'], $template);
$template = str_replace("{{t4}}", $pagrindinis['t4'], $template);
$template = str_replace("{{t5}}", $pagrindinis['t5'], $template);
$template = str_replace("{{i1}}", $pagrindinis['i1'], $template);
$template = str_replace("{{p2}}", $pagrindinis['p2'], $template);
$template = str_replace("{{li5}}", $pagrindinis['li5'], $template);
$template = str_replace("{{li6}}", $pagrindinis['li6'], $template);
$template = str_replace("{{li7}}", $pagrindinis['li7'], $template);
$template = str_replace("{{li8}}", $pagrindinis['li8'], $template);
$template = str_replace("{{li9}}", $pagrindinis['li9'], $template);
$template = str_replace("{{li10}}", $pagrindinis['li10'], $template);


// FOOTER duomenys
$template = str_replace("{{sukis}}", $footer['sukis'], $template);
$template = str_replace("{{kontaktai}}", $footer['kontaktai'], $template);
$template = str_replace("{{copy}}", $footer['copy'], $template);

// Atvaizduojame HTML su įterptais duomenimis
echo $template;
?>