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

// LEOPARD 2A6 duomenys
$sqlPagrindinis = "SELECT * FROM leopard_2a6";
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

$kaire = [
    "k1" => "Įgula:",
    "k2" => "Eksploatuojamas nuo:",
    "k3" => "Eksploatacija baigta:",
    "k4" => "Amfibinis:",
    "k5" => "Kuras:",
    "k6" => "Galia:",
    "k7" => "Didž. greitis:",
    "k8" => "Veikimo nuotolis:",
    "k9" => "Aukštis:",
    "k10" => "Ilgis:",
    "k11" => "Svoris:",
    "k12" => "Plotis:"
];

// Nuskaitome HTML šabloną kaip tekstą
$template = file_get_contents('template.html');

// Patikriname, ar šablonas buvo sėkmingai nuskaitytas
if ($template === false) {
    die("Nepavyko nuskaityti HTML šablono");
}
// Pakeičiame šablono vietas su duomenimis iš duomenų bazės
// HEAD duomenys
$template = str_replace("{{title_leopard_2a6}}", $head['title_leopard_2a6'], $template);

// HEADER duomenys
$template = str_replace("{{leopard_2a6_pavadinimas}}", $header['leopard_2a6_pavadinimas'], $template);


// LEOPARD 2A6 duomenys
// Kairės lentelės pusės duomenys iš PHP
foreach ($kaire as $key => $value) {
    $template = str_replace("{{" . $key . "}}", $value, $template);
}

$template = str_replace("{{antraste_tekstas}}", $pagrindinis['antraste_tekstas'], $template);
$template = str_replace("{{NATO}}", $pagrindinis['NATO'], $template);
$template = str_replace("{{igula}}", $pagrindinis['igula'], $template);
$template = str_replace("{{eksploatuojamas_nuo}}", $pagrindinis['eksploatuojamas_nuo'], $template);
$template = str_replace("{{eksploatacija_baigta}}", $pagrindinis['eksploatacija_baigta'], $template);
$template = str_replace("{{amfibinis}}", $pagrindinis['amfibinis'], $template);
$template = str_replace("{{kuras}}", $pagrindinis['kuras'], $template);
$template = str_replace("{{galia}}", $pagrindinis['galia'], $template);
$template = str_replace("{{didz_greitis}}", $pagrindinis['didz_greitis'], $template);
$template = str_replace("{{veikimo_nuotolis}}", $pagrindinis['veikimo_nuotolis'], $template);
$template = str_replace("{{aukstis}}", $pagrindinis['aukstis'], $template);
$template = str_replace("{{ilgis}}", $pagrindinis['ilgis'], $template);
$template = str_replace("{{svoris}}", $pagrindinis['svoris'], $template);
$template = str_replace("{{plotis}}", $pagrindinis['plotis'], $template);

// FOOTER duomenys
$template = str_replace("{{sukis}}", $footer['sukis'], $template);
$template = str_replace("{{kontaktai}}", $footer['kontaktai'], $template);
$template = str_replace("{{copy}}", $footer['copy'], $template);

// Atvaizduojame HTML su įterptais duomenimis
echo $template;
?>