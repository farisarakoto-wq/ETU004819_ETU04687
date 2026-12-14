<?php

define('DB_HOST', 'localhost');
define('DB_NAME', 'cooperative_livraison');
define('DB_USER', 'root');
define('DB_PASS', '');

function getConnexion()
{
    static $connexion = null;

    if ($connexion === null) {
        $connexion = new PDO(
            'mysql:host=' . DB_HOST . ';dbname=' . DB_NAME . ';charset=utf8mb4',
            DB_USER,
            DB_PASS
        );

        $connexion->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
        $connexion->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);
    }

    return $connexion;
}