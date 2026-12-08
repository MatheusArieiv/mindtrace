<?php
require_once __DIR__ . '/includes/conexao.php';
require_once __DIR__ . '/includes/auth.php';

// Só quem está logado vê o histórico
$usuario = usuario_atual();
if (!$usuario) {
    definir_aviso('Entre na sua conta para ver o seu histórico.');
    header('Location: login.php');
    exit;
}

// Para cada teste da pessoa, pega a área em 1º lugar (maior porcentagem,
// depois mais pontos, depois menor id: a mesma regra do resultado)
$stmt = conectar()->prepare(
    'WITH maximos AS (
         SELECT t.area_id, SUM(t.max_pontos) AS maximo
         FROM (
             SELECT a.pergunta_id, pa.area_id, MAX(pa.pontos) AS max_pontos
             FROM pontuacao_alternativa pa
             JOIN alternativa a ON a.id = pa.alternativa_id
             GROUP BY a.pergunta_id, pa.area_id
         ) t
         GROUP BY t.area_id
     ),
     base AS (
         SELECT te.id AS tentativa_id, te.data_conclusao,
                ar.id AS area_id, ar.nome AS area,
                r.pontuacao, m.maximo,
                ROUND(r.pontuacao / m.maximo * 100, 1) AS percentual
         FROM tentativa te
         JOIN resultado r ON r.tentativa_id = te.id
         JOIN area ar ON ar.id = r.area_id
         JOIN maximos m ON m.area_id = r.area_id
         WHERE te.usuario_id = ?
     ),
     ranking AS (
         SELECT base.*,
                ROW_NUMBER() OVER (
                    PARTITION BY tentativa_id
                    ORDER BY percentual DESC, pontuacao DESC, area_id ASC
                ) AS posicao
         FROM base
     )
     SELECT tentativa_id, data_conclusao, area, pontuacao, maximo, percentual
     FROM ranking
     WHERE posicao = 1
     ORDER BY data_conclusao DESC, tentativa_id DESC'
);
$stmt->execute([$usuario['id']]);
$testes = $stmt->fetchAll();
$total  = count($testes);

$titulo = 'Histórico';
$pagina_atual = 'historico';
require __DIR__ . '/includes/cabecalho.php';
?>

<section class="cabecalho-pagina container">
  <h1>Seu histórico</h1>
  <p>
    <?php if ($total === 0): ?>
      Você ainda não concluiu nenhum teste.
    <?php elseif ($total === 1): ?>
      Você concluiu 1 teste.
    <?php else: ?>
      Você concluiu <?= $total ?> testes. O mais recente é o seu resultado principal.
    <?php endif; ?>
  </p>
</section>

<section class="container resultado">

  <?php if ($total === 0): ?>
    <div class="card" style="text-align: center;">
      <p>Que tal descobrir a sua área de maior afinidade agora?</p>
    </div>
  <?php else: ?>
    <?php foreach ($testes as $i => $t): ?>
      <div class="card item-historico">
        <div class="item-historico-info">
          <?php if ($i === 0): ?>
            <span class="etiqueta-resultado">Mais recente</span>
          <?php endif; ?>
          <strong>Teste <?= $total - $i ?></strong>
          <span class="item-data">
            <?= htmlspecialchars((new DateTime($t['data_conclusao']))->format('d/m/Y \à\s H:i')) ?>
          </span>
        </div>

        <div class="item-historico-area">
          <span class="item-area-nome"><?= htmlspecialchars($t['area']) ?></span>
          <small>
            <?= htmlspecialchars($t['percentual']) ?>% de afinidade
            · <?= (int) $t['pontuacao'] ?>/<?= (int) $t['maximo'] ?> pts
          </small>
        </div>

        <a href="resultado.php?id=<?= (int) $t['tentativa_id'] ?>" class="btn secundario">Ver resultado</a>
      </div>
    <?php endforeach; ?>
  <?php endif; ?>

  <div class="botoes" style="margin: 30px 0 20px;">
    <a href="teste.php" class="btn">Fazer o teste novamente</a>
  </div>

</section>

<?php require __DIR__ . '/includes/rodape.php'; ?>