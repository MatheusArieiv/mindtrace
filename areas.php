<?php
require_once __DIR__ . '/includes/conexao.php';

$titulo = 'Áreas da tecnologia';
$pagina_atual = 'areas';

$areas = conectar()
    ->query('SELECT id, nome, descricao_perfil, profissoes, sugestoes_estudo, imagem FROM area ORDER BY id')
    ->fetchAll();

require __DIR__ . '/includes/cabecalho.php';
?>

<section class="cabecalho-pagina container">
  <h1>Áreas da tecnologia</h1>
  <p>As 8 áreas que o teste analisa.</p>
</section>

<section class="container">
  <div class="grade-areas">
    <?php foreach ($areas as $area): ?>
      <article class="card card-area" id="area-<?= (int) $area['id'] ?>">
        <?php if (!empty($area['imagem'])): ?>
          <img class="imagem-area"
               src="img/areas/<?= htmlspecialchars($area['imagem']) ?>"
               alt="Ilustração da área <?= htmlspecialchars($area['nome']) ?>"
               loading="lazy" onerror="this.remove()">
        <?php endif; ?>

        <h3><?= htmlspecialchars($area['nome']) ?></h3>
        <p><?= htmlspecialchars($area['descricao_perfil']) ?></p>

        <span class="rotulo">Profissões relacionadas</span>
        <p><?= htmlspecialchars($area['profissoes']) ?></p>

        <span class="rotulo">Por onde começar</span>
        <p><?= htmlspecialchars($area['sugestoes_estudo']) ?></p>
      </article>
    <?php endforeach; ?>
  </div>

  <div class="botoes" style="margin-bottom: 20px;">
    <a href="teste.php" class="btn">Descobrir a minha área</a>
  </div>
</section>

<?php require __DIR__ . '/includes/rodape.php'; ?>