<?php
require_once __DIR__ . '/includes/conexao.php';

$pdo = conectar();

// 1) Números gerais
$totais = $pdo->query(
    'SELECT (SELECT COUNT(*) FROM usuario) AS usuarios,
            (SELECT COUNT(*) FROM tentativa) AS testes,
            (SELECT COUNT(DISTINCT usuario_id) FROM tentativa) AS usuarios_com_teste'
)->fetch();

// 2) Em quantos testes cada área foi a de maior afinidade
$distribuicao = $pdo->query(
    'SELECT ar.nome AS area,
            COUNT(p.tentativa_id) AS total,
            ROUND(COUNT(p.tentativa_id)
                  / NULLIF((SELECT COUNT(*) FROM tentativa), 0) * 100, 1) AS participacao
     FROM area ar
     LEFT JOIN vw_resultado_principal p ON p.area_id = ar.id
     GROUP BY ar.id, ar.nome
     ORDER BY total DESC, ar.id'
)->fetchAll();

// 3) Pontuação média de cada área, em pontos e em porcentagem do máximo
$medias = $pdo->query(
    'SELECT ar.nome AS area,
            ROUND(AVG(r.pontuacao), 1) AS media_pontos,
            ROUND(AVG(r.pontuacao / m.maximo * 100), 1) AS media_percentual
     FROM resultado r
     JOIN area ar ON ar.id = r.area_id
     JOIN vw_maximo_area m ON m.area_id = r.area_id
     GROUP BY ar.id, ar.nome
     ORDER BY media_percentual DESC'
)->fetchAll();

// 4) Testes concluídos por dia (últimos 7 dias com atividade)
$por_dia = $pdo->query(
    'SELECT DATE(data_conclusao) AS dia, COUNT(*) AS testes
     FROM tentativa
     GROUP BY DATE(data_conclusao)
     ORDER BY dia DESC
     LIMIT 7'
)->fetchAll();

// 5) Cada usuário: quantos testes fez e o último resultado
$usuarios = $pdo->query(
    'SELECT u.nome,
            COUNT(t.id) AS testes,
            ult.area AS ultimo_resultado,
            ult.percentual AS ultimo_percentual,
            ult.data_conclusao AS ultima_data
     FROM usuario u
     LEFT JOIN tentativa t ON t.usuario_id = u.id
     LEFT JOIN (
         SELECT p.usuario_id, p.area, p.percentual, p.data_conclusao,
                ROW_NUMBER() OVER (
                    PARTITION BY p.usuario_id
                    ORDER BY p.data_conclusao DESC, p.tentativa_id DESC
                ) AS ordem
         FROM vw_resultado_principal p
     ) ult ON ult.usuario_id = u.id AND ult.ordem = 1
     GROUP BY u.id, u.nome, ult.area, ult.percentual, ult.data_conclusao
     ORDER BY (ult.data_conclusao IS NULL), ult.data_conclusao DESC, u.nome'
)->fetchAll();

$mais_frequente = ($distribuicao && (int) $distribuicao[0]['total'] > 0) ? $distribuicao[0]['area'] : '—';
$maior_dia = $por_dia ? max(array_column($por_dia, 'testes')) : 1;

$titulo = 'Relatório geral';
$pagina_atual = 'relatorio';
require __DIR__ . '/includes/cabecalho.php';
?>

<section class="cabecalho-pagina container">
  <h1>Relatório geral</h1>
  <p>Um retrato de todos os testes feitos no MINDTRACE.</p>
</section>

<section class="container resultado">

  <div class="resumo">
    <div class="card"><div class="numero-resumo"><?= (int) $totais['usuarios'] ?></div><div>Usuários cadastrados</div></div>
    <div class="card"><div class="numero-resumo"><?= (int) $totais['testes'] ?></div><div>Testes concluídos</div></div>
    <div class="card"><div class="numero-resumo"><?= (int) $totais['usuarios_com_teste'] ?></div><div>Usuários que fizeram o teste</div></div>
    <div class="card"><div class="numero-resumo texto"><?= htmlspecialchars($mais_frequente) ?></div><div>Área mais frequente</div></div>
  </div>

  <h2 class="titulo-secao">Área de maior afinidade nos testes</h2>
  <div class="card">
    <?php foreach ($distribuicao as $d): ?>
      <div class="linha-area">
        <div class="linha-area-topo">
          <span><?= htmlspecialchars($d['area']) ?></span>
          <span class="linha-area-valor"><?= (int) $d['total'] ?> teste(s) · <?= htmlspecialchars((string) ($d['participacao'] ?? 0)) ?>%</span>
        </div>
        <div class="barra-fundo"><div class="barra" style="width: <?= (float) ($d['participacao'] ?? 0) ?>%"></div></div>
      </div>
    <?php endforeach; ?>
  </div>

  <h2 class="titulo-secao">Pontuação média por área</h2>
  <div class="card">
    <?php if (!$medias): ?>
      <p>Ainda não há testes para calcular as médias.</p>
    <?php endif; ?>
    <?php foreach ($medias as $m): ?>
      <div class="linha-area">
        <div class="linha-area-topo">
          <span><?= htmlspecialchars($m['area']) ?></span>
          <span class="linha-area-valor"><?= htmlspecialchars($m['media_pontos']) ?> pts em média · <?= htmlspecialchars($m['media_percentual']) ?>%</span>
        </div>
        <div class="barra-fundo"><div class="barra" style="width: <?= (float) $m['media_percentual'] ?>%"></div></div>
      </div>
    <?php endforeach; ?>
  </div>

  <h2 class="titulo-secao">Testes por dia</h2>
  <div class="card">
    <?php if (!$por_dia): ?>
      <p>Ainda não há testes concluídos.</p>
    <?php endif; ?>
    <?php foreach ($por_dia as $dia): ?>
      <div class="linha-area">
        <div class="linha-area-topo">
          <span><?= htmlspecialchars((new DateTime($dia['dia']))->format('d/m/Y')) ?></span>
          <span class="linha-area-valor"><?= (int) $dia['testes'] ?> teste(s)</span>
        </div>
        <div class="barra-fundo"><div class="barra" style="width: <?= (int) $dia['testes'] / $maior_dia * 100 ?>%"></div></div>
      </div>
    <?php endforeach; ?>
  </div>

  <h2 class="titulo-secao">Usuários e últimos resultados</h2>
  <div class="tabela-wrap">
    <table>
      <thead>
        <tr>
          <th>Usuário</th>
          <th class="num">Testes realizados</th>
          <th>Último resultado</th>
          <th>Data e hora do último resultado</th>
        </tr>
      </thead>
      <tbody>
        <?php foreach ($usuarios as $u): ?>
          <tr>
            <td><?= htmlspecialchars($u['nome']) ?></td>
            <td class="num"><?= (int) $u['testes'] ?></td>
            <?php if ($u['ultimo_resultado']): ?>
              <td><?= htmlspecialchars($u['ultimo_resultado']) ?> (<?= htmlspecialchars($u['ultimo_percentual']) ?>%)</td>
              <td><?= htmlspecialchars((new DateTime($u['ultima_data']))->format('d/m/Y H:i')) ?></td>
            <?php else: ?>
              <td>Ainda não concluiu</td>
              <td>—</td>
            <?php endif; ?>
          </tr>
        <?php endforeach; ?>
      </tbody>
    </table>
  </div>

  <div class="aviso" style="margin-top: 26px;">
    <strong>Observação:</strong> os números refletem os testes feitos neste site, que é uma brincadeira de afinidade, e não uma pesquisa científica.
  </div>

</section>

<?php require __DIR__ . '/includes/rodape.php'; ?>