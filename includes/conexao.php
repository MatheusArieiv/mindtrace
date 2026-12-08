<?php
function conectar(): PDO
{
    static $pdo = null;

    if ($pdo !== null) {
        return $pdo;
    }

    $config = require __DIR__ . '/config.php';

    $dsn = "mysql:host={$config['host']};dbname={$config['banco']};charset={$config['charset']}";

    $opcoes = [
        PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        PDO::ATTR_EMULATE_PREPARES   => false,
    ];

    try {
        $pdo = new PDO($dsn, $config['usuario'], $config['senha'], $opcoes);
                date_default_timezone_set('America/Sao_Paulo');
        $pdo->exec("SET time_zone = '-03:00'");
    } catch (PDOException $e) {
        error_log('Erro de conexão: ' . $e->getMessage());
        http_response_code(500);
        exit('Não foi possível conectar ao banco de dados.');
    }

    return $pdo;
}