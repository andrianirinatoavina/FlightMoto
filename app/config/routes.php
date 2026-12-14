<?php

Flight::route('/test-db', function() {

    $db = Flight::get('db');

    $result = $db->query('SELECT DATABASE()')->fetch();

    echo 'Connexion réussie ! Base : ' . $result['DATABASE()'];

});