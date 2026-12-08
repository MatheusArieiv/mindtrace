<?php
require_once __DIR__ . '/includes/conexao.php';
require_once __DIR__ . '/includes/auth.php';
require_once __DIR__ . '/includes/tentativas.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    header('Location: teste.php');
    exit;
}

if (!csrf_valido($_POST['csrf'] ?? null)) {
    definir_aviso('Sua sessão expirou. Refaça o teste, por favor.');
    header('Location: teste.php');
    exit;
}

$pdo = conectar();
$respostas = validar_respostas($pdo, $_POST['resp'] ?? null);

if ($respostas === null) {
    definir_aviso('Não foi possível validar as suas respostas. Refaça o teste, por favor.');
    header('Location: teste.php');
    exit;
}

$usuario = usuario_atual();

if ($usuario) {
    // Já está logado: grava direto
    try {
        $tentativa_id = salvar_tentativa($pdo, $usuario['id'], $respostas);
    } catch (Throwable $e) {
        error_log('Erro ao salvar o teste: ' . $e->getMessage());
        definir_aviso('Não foi possível salvar o seu teste. Tente novamente.');
        header('Location: teste.php');
        exit;
    }

    definir_aviso('Teste concluído! Aqui está o seu resultado.');
    header('Location: resultado.php?id=' . $tentativa_id);
    exit;
}

// Visitante: guarda na sessão do servidor e pede login ou cadastro
$_SESSION['respostas_pendentes'] = $respostas;
definir_aviso('Teste concluído! Entre ou crie uma conta para ver o seu resultado.');
header('Location: login.php');
exit;