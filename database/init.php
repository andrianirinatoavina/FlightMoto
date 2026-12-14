<?php

$config = require __DIR__ . '/../app/config/config.php';

$dsn = 'mysql:host=' . $config['host']
     . ';dbname=' . $config['dbname']
     . ';charset=' . $config['charset'];

$options = [
    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    PDO::ATTR_EMULATE_PREPARES => false
];

try {
    $db = new PDO(
        $dsn,
        $config['user'],
        $config['password'],
        $options
    );

    Flight::set('db', $db);

} catch (PDOException $e) {
    die('Erreur de connexion à la base de données : ' . $e->getMessage());
}