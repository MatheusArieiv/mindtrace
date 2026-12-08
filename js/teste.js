(function () {
  const perguntas = JSON.parse(document.getElementById('dados-teste').textContent);
  const respostas = {}; // id da pergunta -> id da alternativa escolhida
  let atual = 0;

  const elContador = document.getElementById('contador');
  const elBarra = document.getElementById('barra');
  const elImagem = document.getElementById('imagem');
  const elEnunciado = document.getElementById('enunciado');
  const elAlternativas = document.getElementById('alternativas');
  const elVoltar = document.getElementById('voltar');
  const elProxima = document.getElementById('proxima');
  const form = document.getElementById('form-finalizar');

  // Se a imagem ainda não existe, simplesmente não mostra
  elImagem.addEventListener('error', function () {
    elImagem.hidden = true;
  });

  if (!perguntas.length) {
    elEnunciado.textContent = 'O teste ainda não tem perguntas cadastradas.';
    elVoltar.hidden = true;
    elProxima.hidden = true;
    return;
  }

  function mostrar() {
    const p = perguntas[atual];

    elContador.textContent = 'Pergunta ' + (atual + 1) + ' de ' + perguntas.length;
    elBarra.style.width = ((atual + 1) / perguntas.length * 100) + '%';
    elEnunciado.textContent = p.enunciado;

    if (p.imagem) {
      elImagem.hidden = false;
      elImagem.src = 'img/' + p.imagem;
      elImagem.alt = 'Ilustração da pergunta ' + p.numero;
    } else {
      elImagem.hidden = true;
    }

    elAlternativas.innerHTML = '';
    p.alternativas.forEach(function (alt) {
      const botao = document.createElement('button');
      botao.type = 'button';
      botao.className = 'alternativa';
      botao.textContent = alt.texto;

      if (respostas[p.id] === alt.id) {
        botao.classList.add('escolhida');
      }

      botao.addEventListener('click', function () {
        respostas[p.id] = alt.id;
        elAlternativas.querySelectorAll('.alternativa').forEach(function (b) {
          b.classList.remove('escolhida');
        });
        botao.classList.add('escolhida');
        elProxima.disabled = false;
      });

      elAlternativas.appendChild(botao);
    });

    elVoltar.disabled = (atual === 0);
    elProxima.disabled = (respostas[p.id] === undefined);
    elProxima.textContent = (atual === perguntas.length - 1) ? 'Finalizar' : 'Próxima';
  }

  function finalizar() {
    const completo = perguntas.every(function (p) {
      return respostas[p.id] !== undefined;
    });
    if (!completo) {
      return;
    }

    elProxima.disabled = true;
    elVoltar.disabled = true;

    Object.keys(respostas).forEach(function (idPergunta) {
      const campo = document.createElement('input');
      campo.type = 'hidden';
      campo.name = 'resp[' + idPergunta + ']';
      campo.value = respostas[idPergunta];
      form.appendChild(campo);
    });

    form.submit();
  }

  elProxima.addEventListener('click', function () {
    if (atual === perguntas.length - 1) {
      finalizar();
    } else {
      atual++;
      mostrar();
      window.scrollTo(0, 0);
    }
  });

  elVoltar.addEventListener('click', function () {
    if (atual > 0) {
      atual--;
      mostrar();
      window.scrollTo(0, 0);
    }
  });

  mostrar();
})();