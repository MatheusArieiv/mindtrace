<?php
require_once __DIR__ . '/includes/conexao.php';
require_once __DIR__ . '/includes/auth.php';
require_once __DIR__ . '/includes/tentativas.php';

// Quem já está logado não precisa se cadastrar
if (usuario_logado()) {
    header('Location: index.php');
    exit;
}

$erros = [];
$nome = '';
$email = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $nome      = trim($_POST['nome'] ?? '');
    $email     = strtolower(trim($_POST['email'] ?? ''));
    $senha     = $_POST['senha'] ?? '';
    $confirmar = $_POST['confirmar'] ?? '';

    // O PHP valida de novo: o JavaScript do navegador pode ser burlado
    if (!csrf_valido($_POST['csrf'] ?? null)) {
        $erros['geral'] = 'Sua sessão expirou. Atualize a página e tente de novo.';
    }
    if (mb_strlen($nome) < 2 || mb_strlen($nome) > 100) {
        $erros['nome'] = 'Informe seu nome (de 2 a 100 caracteres).';
    }
    if (!filter_var($email, FILTER_VALIDATE_EMAIL) || mb_strlen($email) > 150) {
        $erros['email'] = 'Informe um e-mail válido.';
    }
    if (strlen($senha) < 8) {
        $erros['senha'] = 'A senha precisa ter pelo menos 8 caracteres.';
    } elseif (strlen($senha) > 72) {
        $erros['senha'] = 'A senha pode ter no máximo 72 caracteres.';
    }
    if ($senha !== $confirmar) {
        $erros['confirmar'] = 'As senhas não conferem.';
    }

    if (!$erros) {
        $pdo = conectar();

        try {
            $stmt = $pdo->prepare(
                'INSERT INTO usuario (nome, email, senha_hash) VALUES (:nome, :email, :hash)'
            );
            $stmt->execute([
                ':nome'  => $nome,
                ':email' => $email,
                ':hash'  => password_hash($senha, PASSWORD_DEFAULT),
            ]);

            $novo_id = (int) $pdo->lastInsertId();
            entrar_na_sessao($novo_id, $nome);
            definir_aviso('Conta criada! Bem-vindo(a), ' . $nome . '.');
            header('Location: ' . destino_pos_login($pdo, $novo_id));
            
            exit;
        } catch (PDOException $e) {
            if (($e->errorInfo[1] ?? 0) === 1062) {
                // O UNIQUE do banco barrou um e-mail repetido
                $erros['email'] = 'Este e-mail já está cadastrado.';
            } else {
                error_log('Erro no cadastro: ' . $e->getMessage());
                $erros['geral'] = 'Não foi possível concluir o cadastro. Tente novamente.';
            }
        }
    }
}

$titulo = 'Cadastro';
$pagina_atual = 'cadastro';
$scripts = ['js/cadastro.js'];
require __DIR__ . '/includes/cabecalho.php';
?>

<section class="formulario">
  <h1>Crie sua conta</h1>
  <p class="sub">Leva menos de um minuto e libera o seu resultado e o seu histórico.</p>

  <?php if (!empty($erros['geral'])): ?>
    <div class="mensagem erro"><?= htmlspecialchars($erros['geral']) ?></div>
  <?php endif; ?>

  <form id="form-cadastro" method="post" action="cadastro.php" novalidate>
    <input type="hidden" name="csrf" value="<?= htmlspecialchars(token_csrf()) ?>">

    <div class="campo">
      <label for="nome">Nome</label>
      <input type="text" id="nome" name="nome" maxlength="100" autocomplete="name"
             value="<?= htmlspecialchars($nome) ?>"
             class="<?= isset($erros['nome']) ? 'invalido' : '' ?>">
      <div class="erro-campo" id="erro-nome"><?= htmlspecialchars($erros['nome'] ?? '') ?></div>
    </div>

    <div class="campo">
      <label for="email">E-mail</label>
      <input type="email" id="email" name="email" maxlength="150" autocomplete="email"
             value="<?= htmlspecialchars($email) ?>"
             class="<?= isset($erros['email']) ? 'invalido' : '' ?>">
      <div class="erro-campo" id="erro-email"><?= htmlspecialchars($erros['email'] ?? '') ?></div>
    </div>

    <div class="campo">
      <label for="senha">Senha</label>
      <input type="password" id="senha" name="senha" autocomplete="new-password"
             class="<?= isset($erros['senha']) ? 'invalido' : '' ?>">
      <div class="erro-campo" id="erro-senha"><?= htmlspecialchars($erros['senha'] ?? '') ?></div>
    </div>

    <div class="campo">
      <label for="confirmar">Confirme a senha</label>
      <input type="password" id="confirmar" name="confirmar" autocomplete="new-password"
             class="<?= isset($erros['confirmar']) ? 'invalido' : '' ?>">
      <div class="erro-campo" id="erro-confirmar"><?= htmlspecialchars($erros['confirmar'] ?? '') ?></div>
    </div>

    <button type="submit" class="btn">Cadastrar</button>
  </form>

  <p class="sub" style="margin-top: 18px;">Já tem conta? <a href="login.php" class="link">Entrar</a></p>
</section>

<?php require __DIR__ . '/includes/rodape.php'; ?>