<?php
require_once __DIR__ . '/includes/conexao.php';
require_once __DIR__ . '/includes/auth.php';

$pdo = conectar();

$perguntas = $pdo->query(
    'SELECT id, numero, enunciado, imagem FROM pergunta ORDER BY numero'
)->fetchAll();

$alternativas = $pdo->query(
    'SELECT id, pergunta_id, texto FROM alternativa ORDER BY pergunta_id, ordem'
)->fetchAll();

$por_pergunta = [];
foreach ($alternativas as $a) {
    $por_pergunta[$a['pergunta_id']][] = [
        'id'    => (int) $a['id'],
        'texto' => $a['texto'],
    ];
}

// Só o necessário para montar a tela (sem nenhuma informação de pontuação)
$dados = [];
foreach ($perguntas as $p) {
    $dados[] = [
        'id'           => (int) $p['id'],
        'numero'       => (int) $p['numero'],
        'enunciado'    => $p['enunciado'],
        'imagem'       => $p['imagem'],
        'alternativas' => $por_pergunta[$p['id']] ?? [],
    ];
}

$json = json_encode($dados, JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT | JSON_UNESCAPED_UNICODE);

$titulo = 'Teste';
$pagina_atual = 'teste';
$scripts = ['js/teste.js'];
require __DIR__ . '/includes/cabecalho.php';
?>

<section class="container teste">
  <div class="progresso"><div class="progresso-barra" id="barra"></div></div>
  <p class="progresso-texto" id="contador"></p>

  <div class="card cartao-pergunta">
    <img id="imagem" class="imagem-pergunta" alt="" hidden>
    <h2 id="enunciado"></h2>
    <div id="alternativas" class="alternativas"></div>
  </div>

  <div class="navegacao">
    <button type="button" class="btn secundario" id="voltar">Voltar</button>
    <button type="button" class="btn" id="proxima" disabled>Próxima</button>
  </div>

  <form id="form-finalizar" method="post" action="finalizar.php">
    <input type="hidden" name="csrf" value="<?= htmlspecialchars(token_csrf()) ?>">
  </form>
</section>

<script id="dados-teste" type="application/json"><?= $json ?></script>

<?php require __DIR__ . '/includes/rodape.php'; ?>