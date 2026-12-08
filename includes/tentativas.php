<?php
// Regras do teste: validar as respostas, salvar a tentativa e calcular o resultado

// Confere se as respostas enviadas pelo navegador são legítimas.
// Devolve [id_da_pergunta => id_da_alternativa] ou null se algo estiver errado.
function validar_respostas(PDO $pdo, $enviadas): ?array
{
    if (!is_array($enviadas)) {
        return null;
    }

    // De qual pergunta é cada alternativa (a verdade vem do banco, não do navegador)
    $dono = [];
    foreach ($pdo->query('SELECT id, pergunta_id FROM alternativa')->fetchAll() as $linha) {
        $dono[(int) $linha['id']] = (int) $linha['pergunta_id'];
    }

    $ids_perguntas = array_map(
        'intval',
        $pdo->query('SELECT id FROM pergunta')->fetchAll(PDO::FETCH_COLUMN)
    );
    if (!$ids_perguntas) {
        return null;
    }

    $limpas = [];
    foreach ($ids_perguntas as $id_pergunta) {
        $valor = $enviadas[$id_pergunta] ?? null;

        // Toda pergunta precisa ter resposta, e a alternativa precisa pertencer a ela
        if (!is_scalar($valor) || !ctype_digit((string) $valor)) {
            return null;
        }
        $alternativa = (int) $valor;
        if (($dono[$alternativa] ?? null) !== $id_pergunta) {
            return null;
        }
        $limpas[$id_pergunta] = $alternativa;
    }

    return $limpas;
}

// Grava a tentativa, as respostas e o resultado. Tudo ou nada (transação).
function salvar_tentativa(PDO $pdo, int $usuario_id, array $respostas): int
{
    $pdo->beginTransaction();

    try {
        $pdo->prepare('INSERT INTO tentativa (usuario_id) VALUES (?)')
            ->execute([$usuario_id]);
        $tentativa_id = (int) $pdo->lastInsertId();

        $insere = $pdo->prepare(
            'INSERT INTO resposta (tentativa_id, pergunta_id, alternativa_id) VALUES (?, ?, ?)'
        );
        foreach ($respostas as $pergunta_id => $alternativa_id) {
            $insere->execute([$tentativa_id, $pergunta_id, $alternativa_id]);
        }

        // Soma os pontos de cada uma das 8 áreas (inclusive as que ficaram com zero)
        $pdo->prepare(
            'INSERT INTO resultado (tentativa_id, area_id, pontuacao)
             SELECT ?, ar.id, COALESCE(SUM(x.pontos), 0)
             FROM area ar
             LEFT JOIN (
                 SELECT pa.area_id, pa.pontos
                 FROM resposta r
                 JOIN pontuacao_alternativa pa ON pa.alternativa_id = r.alternativa_id
                 WHERE r.tentativa_id = ?
             ) x ON x.area_id = ar.id
             GROUP BY ar.id'
        )->execute([$tentativa_id, $tentativa_id]);

        $pdo->commit();
        return $tentativa_id;
    } catch (Throwable $e) {
        $pdo->rollBack();
        throw $e;
    }
}

// Para onde mandar a pessoa logo depois do login ou do cadastro
function destino_pos_login(PDO $pdo, int $usuario_id): string
{
    // 1) Havia um teste feito antes de entrar: salva agora
    if (!empty($_SESSION['respostas_pendentes'])) {
        $respostas = $_SESSION['respostas_pendentes'];
        unset($_SESSION['respostas_pendentes']);

        try {
            return 'resultado.php?id=' . salvar_tentativa($pdo, $usuario_id, $respostas);
        } catch (Throwable $e) {
            error_log('Erro ao salvar teste pendente: ' . $e->getMessage());
            definir_aviso('Não foi possível salvar o seu teste. Refaça, por favor.');
            return 'teste.php';
        }
    }

    // 2) Já concluiu algum teste: vai ao resultado mais recente
    $stmt = $pdo->prepare(
        'SELECT id FROM tentativa WHERE usuario_id = ? ORDER BY data_conclusao DESC, id DESC LIMIT 1'
    );
    $stmt->execute([$usuario_id]);
    if ($stmt->fetchColumn()) {
        return 'resultado.php';
    }

    // 3) Nunca concluiu: começa pela primeira pergunta
    return 'teste.php';
}