<?php
require_once __DIR__ . '/auth.php';

$titulo = $titulo ?? 'MINDTRACE';
$pagina_atual = $pagina_atual ?? '';
$usuario = usuario_atual();
$aviso = pegar_aviso();

function menu_ativo(string $pagina, string $atual): string
{
    return $pagina === $atual ? ' class="ativo"' : '';
}
?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title><?= htmlspecialchars($titulo) ?> - MINDTRACE</title>
  <link rel="stylesheet" href="css/style.css">
</head>
<body>
  <header class="topo">
    <div class="container">
      <a href="index.php" class="logo">MINDTRACE</a>
      <nav>
        <ul>
          <li><a href="index.php"<?= menu_ativo('index', $pagina_atual) ?>>Home</a></li>
          <li><a href="como-funciona.php"<?= menu_ativo('como-funciona', $pagina_atual) ?>>Como funciona</a></li>
          <li><a href="areas.php"<?= menu_ativo('areas', $pagina_atual) ?>>Áreas</a></li>
          <li><a href="teste.php"<?= menu_ativo('teste', $pagina_atual) ?>>Teste</a></li>
          <li><a href="relatorio.php"<?= menu_ativo('relatorio', $pagina_atual) ?>>Relatório</a></li>
          <?php if ($usuario): ?>
            <li><a href="historico.php"<?= menu_ativo('historico', $pagina_atual) ?>>Histórico</a></li>
            <li><a href="logout.php">Sair (<?= htmlspecialchars(explode(' ', trim($usuario['nome']))[0]) ?>)</a></li>
          <?php else: ?>
            <li><a href="login.php"<?= menu_ativo('login', $pagina_atual) ?>>Entrar</a></li>
            <li><a href="cadastro.php"<?= menu_ativo('cadastro', $pagina_atual) ?>>Cadastro</a></li>
          <?php endif; ?>
        </ul>
      </nav>
    </div>
  </header>

  <main>
    <?php if ($aviso): ?>
      <div class="aviso-topo"><?= htmlspecialchars($aviso) ?></div>
    <?php endif; ?>