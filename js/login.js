const form = document.getElementById('form-login');
const emailInput = document.getElementById('email');
const senhaInput = document.getElementById('senha');

function marcarErro(input, idErro, texto) {
  input.classList.add('invalido');
  document.getElementById(idErro).textContent = texto;
}

function limparErros() {
  [emailInput, senhaInput].forEach(function (input) {
    input.classList.remove('invalido');
  });
  document.getElementById('erro-email').textContent = '';
  document.getElementById('erro-senha').textContent = '';
}

form.addEventListener('submit', function (evento) {
  limparErros();
  let valido = true;

  if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(emailInput.value.trim())) {
    marcarErro(emailInput, 'erro-email', 'Informe um e-mail válido.');
    valido = false;
  }
  if (senhaInput.value === '') {
    marcarErro(senhaInput, 'erro-senha', 'Informe a sua senha.');
    valido = false;
  }

  // Impede o envio de campos vazios
  if (!valido) {
    evento.preventDefault();
  }
});