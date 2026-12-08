<?php
$titulo = 'Como funciona';
$pagina_atual = 'como-funciona';
require __DIR__ . '/includes/cabecalho.php';
?>

<section class="cabecalho-pagina container">
  <h1>Como funciona</h1>
  <p>Entenda o teste em poucos passos.</p>
</section>

<section class="container">
  <div class="passos">
    <div class="card passo">
      <div class="num">1</div>
      <div>
        <h3>Comece sem conta</h3>
        <p>Você pode abrir o teste e responder logo de cara, sem precisar se cadastrar antes.</p>
      </div>
    </div>
    <div class="card passo">
      <div class="num">2</div>
      <div>
        <h3>Responda 15 situações</h3>
        <p>Cada pergunta traz uma situação do dia a dia e quatro alternativas. Escolha a que mais combina com você. Não existe resposta certa ou errada.</p>
      </div>
    </div>
    <div class="card passo">
      <div class="num">3</div>
      <div>
        <h3>Entre para ver o resultado</h3>
        <p>Ao terminar, faça login ou crie uma conta. As suas respostas ficam guardadas durante esse processo, então você não perde nada.</p>
      </div>
    </div>
    <div class="card passo">
      <div class="num">4</div>
      <div>
        <h3>Descubra o seu perfil</h3>
        <p>O resultado mostra a área de maior afinidade, duas áreas secundárias, a pontuação de cada uma das 8 áreas, uma descrição do perfil, profissões relacionadas e sugestões de estudo.</p>
      </div>
    </div>
    <div class="card passo">
      <div class="num">5</div>
      <div>
        <h3>Refaça quando quiser</h3>
        <p>Cada vez que você refaz o teste, uma nova tentativa é guardada. Os resultados anteriores continuam disponíveis no seu histórico.</p>
      </div>
    </div>
  </div>
</section>

<section class="container">
  <div class="card" style="max-width: 800px; margin: 0 auto 30px;">
    <h3>Como a pontuação funciona</h3>
    <p>Cada alternativa vale pontos para uma ou duas áreas da tecnologia. No final, os pontos de cada área são somados e comparados com o máximo que ela poderia receber. Assim, nenhuma área leva vantagem só por aparecer mais vezes no teste.</p>
  </div>

  <div class="aviso">
    <strong>Importante:</strong> o MINDTRACE é uma brincadeira de afinidade, feita para entretenimento e curiosidade. Não é um teste psicológico nem vocacional validado e não substitui orientação profissional.
  </div>

  <div class="botoes" style="margin-bottom: 20px;">
    <a href="teste.php" class="btn">Fazer o teste</a>
    <a href="areas.php" class="btn secundario">Conhecer as áreas</a>
  </div>
</section>

<?php require __DIR__ . '/includes/rodape.php'; ?>