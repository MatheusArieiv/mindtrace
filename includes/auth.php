<?php
// Sessão, controle de acesso e proteção dos formulários

if (session_status() === PHP_SESSION_NONE) {
        session_set_cookie_params([
        'httponly' => true,
        'samesite' => 'Lax',
        'secure'   => !empty($_SERVER['HTTPS']),
    ]);
    session_start();
}

function usuario_logado(): bool
{
    return isset($_SESSION['usuario_id']);
}

function usuario_atual(): ?array
{
    if (!usuario_logado()) {
        return null;
    }
    return [
        'id'   => (int) $_SESSION['usuario_id'],
        'nome' => $_SESSION['usuario_nome'],
    ];
}

function entrar_na_sessao(int $id, string $nome): void
{
    // Troca o identificador da sessão (evita fixação de sessão),
    // mas mantém os dados, como respostas ainda não salvas do teste
    session_regenerate_id(true);
    $_SESSION['usuario_id'] = $id;
    $_SESSION['usuario_nome'] = $nome;
}

// Token que prova que o formulário veio do nosso próprio site (proteção CSRF)
function token_csrf(): string
{
    if (empty($_SESSION['csrf'])) {
        $_SESSION['csrf'] = bin2hex(random_bytes(32));
    }
    return $_SESSION['csrf'];
}

function csrf_valido(?string $token): bool
{
    return is_string($token)
        && isset($_SESSION['csrf'])
        && hash_equals($_SESSION['csrf'], $token);
}

// Aviso que aparece uma única vez, na próxima página
function definir_aviso(string $mensagem): void
{
    $_SESSION['aviso'] = $mensagem;
}

function pegar_aviso(): ?string
{
    $mensagem = $_SESSION['aviso'] ?? null;
    unset($_SESSION['aviso']);
    return $mensagem;
}