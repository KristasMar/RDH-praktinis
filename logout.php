<?php
session_start();
session_destroy();
header("Location: prisijungti.html");
exit();
?>