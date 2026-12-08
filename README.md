# MINDTRACE

Site interativo e recreativo que descobre a afinidade da pessoa com **8 áreas da tecnologia** a partir de 15 situações do dia a dia, sem perguntas diretas como "você gosta de programar?".

> Projeto final de Desenvolvimento Web e Banco de Dados, curso de Análise e Desenvolvimento de Sistemas.
> Professor: Me. Magalhães Filho. Autor: [seu nome].

**Link público:** [endereço da hospedagem, quando houver]

> O MINDTRACE é uma brincadeira de afinidade. Não é um teste psicológico nem vocacional validado.

## Funcionalidades

- Teste com 15 perguntas ilustradas e 4 alternativas cada.
- O visitante pode fazer o teste sem conta. Ao terminar, precisa entrar ou se cadastrar para ver o resultado, e as respostas são preservadas durante esse processo.
- Resultado com a área de maior afinidade, duas áreas secundárias, pontuação das 8 áreas em pontos e porcentagem, perfil, profissões e sugestões de estudo.
- Cada vez que o teste é refeito, uma nova tentativa é guardada. O resultado mais recente é o principal, e os anteriores ficam no histórico.
- Relatório geral com consultas SQL: totais, área mais frequente, média por área, testes por dia e a lista de usuários com o último resultado.
- Música de fundo (com botão de silenciar) e sons nos botões.

## Tecnologias

HTML, CSS (com Media Queries), JavaScript, PHP 8 (PDO e prepared statements), MySQL 8 e MySQL Workbench.

## Páginas

| Página | Arquivo |
|---|---|
| Home | `index.php` |
| Como funciona | `como-funciona.php` |
| Áreas da tecnologia | `areas.php` |
| Teste | `teste.php` |
| Cadastro | `cadastro.php` |
| Login | `login.php` |
| Resultado | `resultado.php` |
| Histórico | `historico.php` |
| Relatório geral | `relatorio.php` |

## Estrutura de pastas

```
mindtrace/
├── index.php, areas.php, teste.php, ...   (páginas)
├── finalizar.php, logout.php              (scripts de apoio)
├── includes/                              (conexão, sessão, regras do teste, menu e rodapé)
├── css/                                   (estilos)
├── js/                                    (validações, teste e áudio)
├── img/                                   (imagens das perguntas e das áreas)
├── audio/                                 (música e efeitos)
└── database/                              (scripts e dump do banco)
```

## Banco de dados

8 tabelas relacionadas por chaves estrangeiras, 2 views, restrições `UNIQUE` (e-mail, nome da área, número da pergunta, uma resposta por pergunta em cada tentativa) e `CHECK` (número da pergunta de 1 a 15, pontos maiores que zero, pontuação maior ou igual a zero).

```mermaid
erDiagram
    usuario ||--o{ tentativa : "faz"
    tentativa ||--|{ resposta : "contém"
    tentativa ||--|{ resultado : "gera"
    pergunta ||--|{ alternativa : "tem"
    pergunta ||--o{ resposta : "é respondida em"
    alternativa ||--o{ resposta : "é escolhida em"
    alternativa ||--|{ pontuacao_alternativa : "vale"
    area ||--o{ pontuacao_alternativa : "recebe pontos"
    area ||--o{ resultado : "é pontuada em"

    usuario {
        int id PK
        string nome
        string email UK
        string senha_hash
        datetime data_cadastro
    }
    tentativa {
        int id PK
        int usuario_id FK
        datetime data_conclusao
    }
    pergunta {
        int id PK
        int numero UK
        text enunciado
        string imagem
    }
    alternativa {
        int id PK
        int pergunta_id FK
        int ordem
        text texto
    }
    area {
        int id PK
        string nome UK
        text descricao_perfil
        text profissoes
        text sugestoes_estudo
        string imagem
    }
    pontuacao_alternativa {
        int alternativa_id PK, FK
        int area_id PK, FK
        int pontos
    }
    resposta {
        int id PK
        int tentativa_id FK
        int pergunta_id FK
        int alternativa_id FK
    }
    resultado {
        int id PK
        int tentativa_id FK
        int area_id FK
        int pontuacao
    }
```

**Views:** `vw_maximo_area` (máximo de pontos que cada área pode receber) e `vw_resultado_principal` (área principal de cada tentativa).

Arquivos em `database/`:
- `mindtrace_dump.sql`: dump completo (estrutura e dados), usado para restaurar o banco.
- `schema.sql`: criação das tabelas e views, comentada.
- `dados.sql`: conteúdo do teste (áreas, perguntas, alternativas e pontuação).

## Como a pontuação funciona

1. Cada alternativa dá **2 pontos** à sua área principal e, em alguns casos, **1 ponto** a uma área relacionada.
2. No final, o PHP soma os pontos de cada área e grava o resultado.
3. Como as áreas não têm exatamente o mesmo máximo possível, o resultado também mostra a **porcentagem** (pontos divididos pelo máximo da área), e a área principal é a de maior porcentagem.
4. Desempate: maior porcentagem, depois mais pontos e, por fim, o menor número da área.

## Segurança

- Senhas guardadas com `password_hash` e conferidas com `password_verify`.
- Consultas com prepared statements (PDO).
- Autenticação e autorização no PHP: resultado e histórico só abrem para a própria pessoa.
- Validação no JavaScript e de novo no PHP.
- Sessões PHP, token CSRF nos formulários e `htmlspecialchars` na saída.

## Como executar localmente

**Pré-requisitos:** PHP 8 (por exemplo, o do XAMPP) e MySQL 8.

1. Clone o repositório e entre na pasta:
   ```
   git clone [endereço do repositório]
   cd mindtrace
   ```
2. Restaure o banco. Pelo MySQL Workbench: **Server > Data Import > Import from Self-Contained File**, escolha `database/mindtrace_dump.sql` e clique em **Start Import**. Ou, pelo terminal:
   ```
   mysql -u root -p < database/mindtrace_dump.sql
   ```
3. Copie `includes/config.exemplo.php` para `includes/config.php` e preencha a senha do seu MySQL **entre aspas**.
4. Suba o servidor, dentro da pasta do projeto:
   ```
   php -S localhost:8000
   ```
5. Abra `http://localhost:8000`.

## Contas de demonstração

| Nome | E-mail | Senha |
|---|---|---|
| [nome] | [e-mail] | [senha] |
| [nome] | [e-mail] | [senha] |

## Requisitos do trabalho

- [x] Sistema web full-stack com no mínimo 6 páginas (são 9)
- [x] Home e Cadastro responsivos com Media Queries
- [x] Cadastro que grava no banco, com validação JavaScript contra envio vazio
- [x] Banco relacional com 5 ou mais tabelas ligadas por chaves estrangeiras (são 8)
- [x] Restrições `UNIQUE` e `CHECK`
- [x] Página de relatório isolada, com `JOIN`, `COUNT`, `SUM`, `AVG` e `GROUP BY`
- [x] Back-end em PHP
- [x] Código-fonte e dump `.sql` neste repositório
- [ ] Link público: [preencher quando a hospedagem estiver no ar]

## Créditos

**Imagens:** veja `img/CREDITOS.md`.

**Áudio:**
- Música de fundo: [nome, autor, fonte e licença]
- Efeitos sonoros: [nome, autor, fonte e licença]