<?php

// return [
//     'class' => \yii\db\Connection::class,
//     'dsn' => 'pgsql:host=localhost;dbname=yii2basic',
//     'username' => 'postgres',
//     'password' => 'postgres123',
//     'charset' => 'utf8',

//     // Schema cache options (for production environment)
//     //'enableSchemaCache' => true,
//     //'schemaCacheDuration' => 60,
//     //'schemaCache' => 'cache',
// ];


return [
    'class' => yii\db\Connection::class,

    'dsn' => sprintf(
        'pgsql:host=%s;port=%s;dbname=%s',
        getenv('DB_HOST'),
        getenv('DB_PORT'),
        getenv('DB_NAME')
    ),

    'username' => getenv('DB_USER'),
    'password' => getenv('DB_PASSWORD'),

    'charset' => 'utf8',
];

