<?php
require_once __DIR__ . '/includes/conexao.php';
require_once __DIR__ . '/includes/auth.php';

// Só quem está logado vê resultados
$usuario = usuario_atual();
if (!$usuario) {
    definir_aviso('Entre na sua conta para ver o resultado.');
    header('Location: login.php');
    exit;
}

$pdo = conectar();

// Qual tentativa mostrar: a pedida (se for da própria pessoa) ou a mais recente
$id = filter_input(INPUT_GET, 'id', FILTER_VALIDATE_INT);

if ($id) {
    $stmt = $pdo->prepare(
        'SELECT id, data_conclusao FROM tentativa WHERE id = ? AND usuario_id = ?'
    );
    $stmt->execute([$id, $usuario['id']]);
} else {
    $stmt = $pdo->prepare(
        'SELECT id, data_conclusao FROM tentativa
         WHERE usuario_id = ? ORDER BY data_conclusao DESC, id DESC LIMIT 1'
    );
    $stmt->execute([$usuario['id']]);
}
$tentativa = $stmt->fetch();

if (!$tentativa) {
    if ($id) {
        // Pediu um resultado que não existe ou que não é dela
        definir_aviso('Não encontramos esse resultado na sua conta.');
        header('Location: resultado.php');
    } else {
        definir_aviso('Você ainda não concluiu nenhum teste. Que tal começar agora?');
        header('Location: teste.php');
    }
    exit;
}

// Pontuação de cada área nesta tentativa, com o máximo possível e a porcentagem
$stmt = $pdo->prepare(
        'SELECT ar.id, ar.nome, ar.descricao_perfil, ar.profissoes, ar.sugestoes_estudo, ar.imagem,
            r.pontuacao,
            m.maximo,
            ROUND(r.pontuacao / m.maximo * 100, 1) AS percentual
     FROM resultado r
     JOIN area ar ON ar.id = r.area_id
     JOIN (
         SELECT t.area_id, SUM(t.max_pontos) AS maximo
         FROM (
             SELECT a.pergunta_id, pa.area_id, MAX(pa.pontos) AS max_pontos
             FROM pontuacao_alternativa pa
             JOIN alternativa a ON a.id = pa.alternativa_id
             GROUP BY a.pergunta_id, pa.area_id
         ) t
         GROUP BY t.area_id
     ) m ON m.area_id = r.area_id
     WHERE r.tentativa_id = ?
     ORDER BY percentual DESC, r.pontuacao DESC, ar.id ASC'
);
$stmt->execute([$tentativa['id']]);
$areas = $stmt->fetchAll();

if (!$areas) {
    definir_aviso('Não foi possível carregar este resultado.');
    header('Location: teste.php');
    exit;
}

$principal   = $areas[0];
$secundarias = array_slice($areas, 1, 2);
$data        = (new DateTime($tentativa['data_conclusao']))->format('d/m/Y \à\s H:i');

$titulo = 'Seu resultado';
$pagina_atual = 'resultado';
require __DIR__ . '/includes/cabecalho.php';
?>

<section class="cabecalho-pagina container">
  <h1>Seu resultado</h1>
  <p>Teste concluído em <?= htmlspecialchars($data) ?></p>
</section>

<section class="container resultado">

  <div class="card destaque-resultado">
    <span class="etiqueta-resultado">Área de maior afinidade</span>
        <?php if (!empty($principal['imagem'])): ?>
      <img class="imagem-area"
           src="img/areas/<?= htmlspecialchars($principal['imagem']) ?>"
           alt="Ilustração da área <?= htmlspecialchars($principal['nome']) ?>"
           onerror="this.remove()">
    <?php endif; ?>
    <h2><?= htmlspecialchars($principal['nome']) ?></h2>
    <p class="percentual-grande">
      <?= htmlspecialchars($principal['percentual']) ?>% de afinidade
      · <?= (int) $principal['pontuacao'] ?> de <?= (int) $principal['maximo'] ?> pontos
    </p>
    <p><?= htmlspecialchars($principal['descricao_perfil']) ?></p>

    <span class="rotulo">Profissões relacionadas</span>
    <p><?= htmlspecialchars($principal['profissoes']) ?></p>

    <span class="rotulo">Por onde começar</span>
    <p><?= htmlspecialchars($principal['sugestoes_estudo']) ?></p>
  </div>

  <h2 class="titulo-secao">Áreas secundárias</h2>
  <div class="grade-secundarias">
    <?php foreach ($secundarias as $s): ?>
      <div class="card">
        <h3><?= htmlspecialchars($s['nome']) ?></h3>
        <p class="percentual-medio"><?= htmlspecialchars($s['percentual']) ?>% de afinidade</p>
        <p><a href="areas.php#area-<?= (int) $s['id'] ?>" class="link">Saiba mais sobre esta área</a></p>
      </div>
    <?php endforeach; ?>
  </div>

  <h2 class="titulo-secao">Pontuação em todas as áreas</h2>
  <div class="card">
    <?php foreach ($areas as $a): ?>
      <div class="linha-area">
        <div class="linha-area-topo">
          <span><?= htmlspecialchars($a['nome']) ?></span>
          <span class="linha-area-valor">
            <?= (int) $a['pontuacao'] ?>/<?= (int) $a['maximo'] ?> pts · <?= htmlspecialchars($a['percentual']) ?>%
          </span>
        </div>
        <div class="barra-fundo">
          <div class="barra" style="width: <?= (float) $a['percentual'] ?>%"></div>
        </div>
      </div>
    <?php endforeach; ?>
  </div>

  <div class="botoes" style="margin: 30px 0 20px;">
    <a href="teste.php" class="btn">Refazer o teste</a>
    <a href="historico.php" class="btn secundario">Ver meu histórico</a>
  </div>

  <div class="aviso">
    <strong>Lembrete:</strong> este resultado é uma brincadeira de afinidade, feita para entretenimento. Não é um teste psicológico nem vocacional validado e não substitui orientação profissional.
  </div>

</section>

<?php require __DIR__ . '/includes/rodape.php'; ?>