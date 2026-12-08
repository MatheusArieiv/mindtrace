const form = document.getElementById('form-cadastro');
const campos = {
  nome: document.getElementById('nome'),
  email: document.getElementById('email'),
  senha: document.getElementById('senha'),
  confirmar: document.getElementById('confirmar')
};

function marcarErro(campo, texto) {
  campos[campo].classList.add('invalido');
  document.getElementById('erro-' + campo).textContent = texto;
}

function limparErros() {
  Object.keys(campos).forEach(function (campo) {
    campos[campo].classList.remove('invalido');
    document.getElementById('erro-' + campo).textContent = '';
  });
}

form.addEventListener('submit', function (evento) {
  limparErros();
  let valido = true;

  const nome = campos.nome.value.trim();
  const email = campos.email.value.trim();
  const senha = campos.senha.value;
  const confirmar = campos.confirmar.value;

  if (nome.length < 2) {
    marcarErro('nome', 'Informe seu nome (mínimo de 2 letras).');
    valido = false;
  }
  if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
    marcarErro('email', 'Informe um e-mail válido.');
    valido = false;
  }
  if (senha.length < 8) {
    marcarErro('senha', 'A senha precisa ter pelo menos 8 caracteres.');
    valido = false;
  }
  if (confirmar === '' || confirmar !== senha) {
    marcarErro('confirmar', 'As senhas não conferem.');
    valido = false;
  }

  // Impede o envio vazio ou inválido, como o professor pede
  if (!valido) {
    evento.preventDefault();
  }
});