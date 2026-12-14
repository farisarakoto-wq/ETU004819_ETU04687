<?php

class AccueilController
{
    public static function index()
    {
        $connexionOk = false;
        $message = '';

        try {
            getConnexion();
            $connexionOk = true;
            $message = 'Connexion à la base de données réussie.';
        } catch (PDOException $e) {
            $message = 'Erreur de connexion à la base de données.';
        }

        Flight::render('accueil.php', [
            'connexionOk' => $connexionOk,
            'message' => $message
        ]);
    }
}