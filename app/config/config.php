<?php

Flight::register('db', 'PDO', [
    'sqlite:' . __DIR__ . '/../../database/app.sqlite'
]);
