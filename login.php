<?php
require_once __DIR__ . '/includes/conexao.php';
require_once __DIR__ . '/includes/auth.php';
require_once __DIR__ . '/includes/tentativas.php';

// Quem já está logado não precisa entrar de novo
if (usuario_logado()) {
    header('Location: index.php');
    exit;
}

$erros = [];
$email = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $email = strtolower(trim($_POST['email'] ?? ''));
    $senha = $_POST['senha'] ?? '';

    if (!csrf_valido($_POST['csrf'] ?? null)) {
        $erros['geral'] = 'Sua sessão expirou. Atualize a página e tente de novo.';
    } elseif ($email === '' || $senha === '') {
        $erros['geral'] = 'Informe o e-mail e a senha.';
    } else {
        $stmt = conectar()->prepare(
            'SELECT id, nome, senha_hash FROM usuario WHERE email = :email'
        );
        $stmt->execute([':email' => $email]);
        $usuario = $stmt->fetch();

        // password_verify compara a senha digitada com o hash guardado no banco
        if ($usuario && password_verify($senha, $usuario['senha_hash'])) {
            entrar_na_sessao((int) $usuario['id'], $usuario['nome']);
            definir_aviso('Que bom ter você de volta, ' . $usuario['nome'] . '!');
            header('Location: ' . destino_pos_login(conectar(), (int) $usuario['id']));
            exit;
        }

        // Mesma mensagem para e-mail inexistente e senha errada,
        // para ninguém descobrir quais e-mails estão cadastrados
        $erros['geral'] = 'E-mail ou senha incorretos.';
    }
}

$titulo = 'Entrar';
$pagina_atual = 'login';
$scripts = ['js/login.js'];
require __DIR__ . '/includes/cabecalho.php';
?>

<section class="formulario">
  <h1>Entrar</h1>
  <p class="sub">Use o e-mail e a senha do seu cadastro.</p>

  <?php if (!empty($erros['geral'])): ?>
    <div class="mensagem erro"><?= htmlspecialchars($erros['geral']) ?></div>
  <?php endif; ?>

  <form id="form-login" method="post" action="login.php" novalidate>
    <input type="hidden" name="csrf" value="<?= htmlspecialchars(token_csrf()) ?>">

    <div class="campo">
      <label for="email">E-mail</label>
      <input type="email" id="email" name="email" maxlength="150" autocomplete="email"
             value="<?= htmlspecialchars($email) ?>">
      <div class="erro-campo" id="erro-email"></div>
    </div>

    <div class="campo">
      <label for="senha">Senha</label>
      <input type="password" id="senha" name="senha" autocomplete="current-password">
      <div class="erro-campo" id="erro-senha"></div>
    </div>

    <button type="submit" class="btn">Entrar</button>
  </form>

  <p class="sub" style="margin-top: 18px;">Ainda não tem conta? <a href="cadastro.php" class="link">Cadastre-se</a></p>
</section>

<?php require __DIR__ . '/includes/rodape.php'; ?>