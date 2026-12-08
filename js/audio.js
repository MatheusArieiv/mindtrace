(function () {
  const CHAVE = 'mindtraceSom';
  const ARQUIVOS = {
    musica: 'audio/musica/fundo.mp3',
    clique: 'audio/efeitos/clique.mp3',
    escolha: 'audio/efeitos/escolha.mp3'
  };

  function lerEstado() {
    try {
      return JSON.parse(localStorage.getItem(CHAVE)) || {};
    } catch (e) {
      return {};
    }
  }

  function salvarEstado(parcial) {
    try {
      localStorage.setItem(CHAVE, JSON.stringify(Object.assign(lerEstado(), parcial)));
    } catch (e) { /* sem armazenamento: segue sem lembrar */ }
  }

  const estado = lerEstado();
  let musicaLigada = estado.ligado !== false; // por padrão, a música começa ligada

  // Música de fundo
  const musica = new Audio(ARQUIVOS.musica);
  musica.loop = true;
  musica.volume = 0.25;
  musica.preload = 'auto';

  // Retoma do ponto em que a música estava na página anterior
  if (typeof estado.posicao === 'number') {
    musica.addEventListener('loadedmetadata', function () {
      if (musica.duration && estado.posicao < musica.duration) {
        musica.currentTime = estado.posicao;
      }
    }, { once: true });
  }

  function tocarMusica() {
    if (musicaLigada) {
      musica.play().catch(function () { /* o navegador ainda não liberou o som */ });
    }
  }

  setInterval(function () {
    if (!musica.paused) {
      salvarEstado({ posicao: musica.currentTime });
    }
  }, 1000);
  window.addEventListener('pagehide', function () {
    salvarEstado({ posicao: musica.currentTime });
  });

  // Efeitos curtos: tocam sempre, independentemente do botão da música
  function efeito(nome) {
    const som = new Audio(ARQUIVOS[nome]);
    som.volume = 0.5;
    som.play().catch(function () { /* arquivo ausente ou som bloqueado */ });
  }

  // Botão que liga e desliga somente a música de fundo
  const botao = document.createElement('button');
  botao.type = 'button';
  botao.className = 'botao-som';

  function atualizarBotao() {
    botao.textContent = musicaLigada ? '🔊' : '🔇';
    botao.title = musicaLigada ? 'Silenciar a música de fundo' : 'Ligar a música de fundo';
    botao.setAttribute(
      'aria-label',
      musicaLigada ? 'Silenciar a música de fundo' : 'Ligar a música de fundo'
    );
  }

  botao.addEventListener('click', function (evento) {
    evento.stopPropagation(); // o clique neste botão não toca o efeito de clique
    musicaLigada = !musicaLigada;
    salvarEstado({ ligado: musicaLigada });
    if (musicaLigada) {
      tocarMusica();
    } else {
      musica.pause();
    }
    atualizarBotao();
  });

  atualizarBotao();
  document.body.appendChild(botao);

  // Os navegadores só liberam o som depois de uma interação da pessoa
  ['click', 'keydown', 'touchstart'].forEach(function (tipo) {
    document.addEventListener(tipo, tocarMusica, { once: true, capture: true });
  });

  // Efeitos: as alternativas do teste têm som próprio, o resto usa o clique comum
  document.addEventListener('click', function (evento) {
    if (evento.target.closest('.alternativa')) {
      efeito('escolha');
    } else if (evento.target.closest('a, button')) {
      efeito('clique');
    }
  });
})();