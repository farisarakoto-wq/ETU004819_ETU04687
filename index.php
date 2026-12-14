<?php

error_reporting(E_ALL);
ini_set('display_errors', 1);

require_once __DIR__ . '/vendor/autoload.php';
require_once __DIR__ . '/config/database.php';
require_once __DIR__ . '/controllers/AccueilController.php';

Flight::set('flight.views.path', __DIR__ . '/views');

Flight::route('/', function () {
    AccueilController::index();
});

Flight::route('/accueil', function () {
    AccueilController::index();
});

Flight::map('notFound', function () {
    http_response_code(404);
    echo 'Page introuvable';
});

Flight::start();