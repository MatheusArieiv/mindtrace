<?php
require __DIR__ . '/includes/conexao.php';

$titulo = 'Home';
$pagina_atual = 'index';

// As áreas vêm do banco de dados
$areas = conectar()->query('SELECT id, nome FROM area ORDER BY id')->fetchAll();

require __DIR__ . '/includes/cabecalho.php';
?>

<section class="hero">
  <h1>Descubra com qual área da tecnologia você mais combina</h1>
  <p>São 15 situações do dia a dia, 8 áreas da tecnologia e um resultado que mostra o seu perfil. Sem compromisso: é um teste recreativo.</p>
  <div class="botoes">
    <a href="teste.php" class="btn">Fazer o teste</a>
    <a href="como-funciona.php" class="btn secundario">Como funciona</a>
  </div>
</section>

<section class="bloco container">
  <h2>Em três passos</h2>
  <div class="grade">
    <div class="card">
      <h3>1. Responda</h3>
      <p>Escolha a alternativa que mais combina com você em cada uma das 15 situações. Não precisa de conta para começar.</p>
    </div>
    <div class="card">
      <h3>2. Entre para ver</h3>
      <p>Ao terminar, faça login ou crie uma conta rápida para liberar o resultado e guardar o seu histórico.</p>
    </div>
    <div class="card">
      <h3>3. Descubra</h3>
      <p>Veja a sua área de maior afinidade, as áreas secundárias, profissões relacionadas e dicas de estudo.</p>
    </div>
  </div>
</section>

<section class="bloco container">
  <h2>As 8 áreas analisadas</h2>
  <div class="chips">
    <?php foreach ($areas as $area): ?>
      <span class="chip"><?= htmlspecialchars($area['nome']) ?></span>
    <?php endforeach; ?>
  </div>
</section>

<?php require __DIR__ . '/includes/rodape.php'; ?>