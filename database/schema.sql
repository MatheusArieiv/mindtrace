-- =====================================================
-- MINDTRACE - Estrutura do banco de dados
-- Rode este arquivo primeiro, depois o dados.sql
-- =====================================================

CREATE DATABASE IF NOT EXISTS mindtrace
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE mindtrace;

-- -----------------------------------------------------
-- Usuários cadastrados
-- -----------------------------------------------------
CREATE TABLE usuario (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    senha_hash VARCHAR(255) NOT NULL,
    data_cadastro DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- -----------------------------------------------------
-- As 8 áreas da tecnologia
-- -----------------------------------------------------
CREATE TABLE area (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(80) NOT NULL UNIQUE,
    descricao_perfil TEXT NOT NULL,
    profissoes TEXT NOT NULL,
    sugestoes_estudo TEXT NOT NULL,
    imagem VARCHAR(150) NULL
);

-- -----------------------------------------------------
-- As 15 perguntas do teste
-- -----------------------------------------------------
CREATE TABLE pergunta (
    id INT PRIMARY KEY AUTO_INCREMENT,
    numero INT NOT NULL UNIQUE CHECK (numero BETWEEN 1 AND 15),
    enunciado TEXT NOT NULL,
    imagem VARCHAR(150)
);

-- -----------------------------------------------------
-- Alternativas de cada pergunta
-- -----------------------------------------------------
CREATE TABLE alternativa (
    id INT PRIMARY KEY AUTO_INCREMENT,
    pergunta_id INT NOT NULL,
    ordem INT NOT NULL CHECK (ordem > 0),
    texto TEXT NOT NULL,
    UNIQUE (pergunta_id, ordem),
    FOREIGN KEY (pergunta_id) REFERENCES pergunta(id) ON DELETE CASCADE
);

-- -----------------------------------------------------
-- Quantos pontos cada alternativa vale para cada área
-- -----------------------------------------------------
CREATE TABLE pontuacao_alternativa (
    alternativa_id INT NOT NULL,
    area_id INT NOT NULL,
    pontos INT NOT NULL CHECK (pontos > 0),
    PRIMARY KEY (alternativa_id, area_id),
    FOREIGN KEY (alternativa_id) REFERENCES alternativa(id) ON DELETE CASCADE,
    FOREIGN KEY (area_id) REFERENCES area(id)
);

-- -----------------------------------------------------
-- Cada teste concluído por um usuário
-- -----------------------------------------------------
CREATE TABLE tentativa (
    id INT PRIMARY KEY AUTO_INCREMENT,
    usuario_id INT NOT NULL,
    data_conclusao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usuario_id) REFERENCES usuario(id) ON DELETE CASCADE
);

-- -----------------------------------------------------
-- Alternativa escolhida em cada pergunta de uma tentativa
-- -----------------------------------------------------
CREATE TABLE resposta (
    id INT PRIMARY KEY AUTO_INCREMENT,
    tentativa_id INT NOT NULL,
    pergunta_id INT NOT NULL,
    alternativa_id INT NOT NULL,
    UNIQUE (tentativa_id, pergunta_id),
    FOREIGN KEY (tentativa_id) REFERENCES tentativa(id) ON DELETE CASCADE,
    FOREIGN KEY (pergunta_id) REFERENCES pergunta(id),
    FOREIGN KEY (alternativa_id) REFERENCES alternativa(id)
);

-- -----------------------------------------------------
-- Pontuação final de cada área em cada tentativa
-- -----------------------------------------------------
CREATE TABLE resultado (
    id INT PRIMARY KEY AUTO_INCREMENT,
    tentativa_id INT NOT NULL,
    area_id INT NOT NULL,
    pontuacao INT NOT NULL CHECK (pontuacao >= 0),
    UNIQUE (tentativa_id, area_id),
    FOREIGN KEY (tentativa_id) REFERENCES tentativa(id) ON DELETE CASCADE,
    FOREIGN KEY (area_id) REFERENCES area(id)
);

-- =====================================================
-- Views
-- =====================================================

-- Máximo de pontos que cada área pode receber no teste inteiro
CREATE OR REPLACE VIEW vw_maximo_area AS
SELECT t.area_id, SUM(t.max_pontos) AS maximo
FROM (
    SELECT a.pergunta_id, pa.area_id, MAX(pa.pontos) AS max_pontos
    FROM pontuacao_alternativa pa
    JOIN alternativa a ON a.id = pa.alternativa_id
    GROUP BY a.pergunta_id, pa.area_id
) t
GROUP BY t.area_id;

-- Área principal de cada teste (maior porcentagem, depois mais pontos, depois menor id)
CREATE OR REPLACE VIEW vw_resultado_principal AS
SELECT x.tentativa_id, x.usuario_id, x.data_conclusao,
       x.area_id, x.area, x.pontuacao, x.maximo, x.percentual
FROM (
    SELECT te.id AS tentativa_id, te.usuario_id, te.data_conclusao,
           ar.id AS area_id, ar.nome AS area, r.pontuacao, m.maximo,
           ROUND(r.pontuacao / m.maximo * 100, 1) AS percentual,
           ROW_NUMBER() OVER (
               PARTITION BY te.id
               ORDER BY ROUND(r.pontuacao / m.maximo * 100, 1) DESC,
                        r.pontuacao DESC, ar.id ASC
           ) AS posicao
    FROM tentativa te
    JOIN resultado r ON r.tentativa_id = te.id
    JOIN area ar ON ar.id = r.area_id
    JOIN vw_maximo_area m ON m.area_id = r.area_id
) x
WHERE x.posicao = 1;