-- =====================================================
-- MINDTRACE - Conteúdo do teste
-- Rode depois do schema.sql, com as tabelas vazias
-- (áreas, perguntas, alternativas e pontuação)
-- =====================================================

USE mindtrace;

-- -----------------------------------------------------
-- As 8 áreas (ids de 1 a 8)
-- -----------------------------------------------------
INSERT INTO area (id, nome, descricao_perfil, profissoes, sugestoes_estudo, imagem) VALUES
(
 1,
 'Desenvolvimento de Software',
 'Você gosta de transformar ideias em algo que funciona. Curte resolver problemas passo a passo, enxergar a lógica por trás das coisas e ver o resultado do seu trabalho ganhar vida em um aplicativo ou site.',
 'Desenvolvedor(a) web, desenvolvedor(a) mobile, engenheiro(a) de software, desenvolvedor(a) de jogos.',
 'Pratique lógica de programação, aprenda uma linguagem como JavaScript, Python ou Java, estude Git e GitHub e monte pequenos projetos para o seu portfólio.',
 'area01.jpg'
),
(
 2,
 'Ciência de Dados e Inteligência Artificial',
 'Você é movido pela curiosidade e gosta de encontrar padrões escondidos nos números. Prefere entender o porquê das coisas com base em evidências e se anima com a ideia de ensinar máquinas a aprender.',
 'Cientista de dados, analista de dados, engenheiro(a) de machine learning, especialista em inteligência artificial.',
 'Estude estatística básica, Python (com bibliotecas de análise e visualização de dados) e SQL, explore conjuntos de dados públicos e conheça as noções iniciais de aprendizado de máquina.',
 'area02.jpg'
),
(
 3,
 'Cibersegurança',
 'Você tem um olhar desconfiado e investigativo, daqueles que pensam em como as coisas poderiam falhar. Gosta de proteger o que importa e de resolver desafios como quem monta um quebra-cabeça.',
 'Analista de segurança, pentester (profissional de testes de invasão), analista de resposta a incidentes, especialista em segurança da informação.',
 'Aprenda fundamentos de redes e de Linux, estude os princípios de segurança da informação e pratique em plataformas de desafios para iniciantes, sempre em ambientes autorizados.',
 'area03.jpg'
),
(
 4,
 'Redes e Infraestrutura',
 'Você gosta de entender como tudo se conecta por baixo dos panos. Valoriza sistemas estáveis, organizados e funcionando sem que ninguém perceba, e se sente bem resolvendo problemas de conexão e de equipamentos.',
 'Administrador(a) de redes, analista de infraestrutura, técnico(a) de suporte, administrador(a) de sistemas.',
 'Estude como funcionam endereços IP, roteadores e protocolos, pratique com simuladores de rede, aprenda Linux e Windows Server e conheça as certificações iniciais da área.',
 'area04.jpg'
),
(
 5,
 'Banco de Dados e Engenharia de Dados',
 'Você gosta de organização e de ver informação bem estruturada. Tem prazer em construir a base sólida que sustenta sistemas inteiros, garantindo que os dados estejam certos, seguros e fáceis de encontrar.',
 'Administrador(a) de banco de dados (DBA), engenheiro(a) de dados, analista de BI, arquiteto(a) de dados.',
 'Domine SQL e modelagem relacional, estude um banco como MySQL ou PostgreSQL, conheça conceitos de ETL e pipelines de dados e pratique modelando bancos para situações reais.',
 'area05.jpg'
),
(
 6,
 'UX/UI e Design Digital',
 'Você pensa nas pessoas por trás da tela. Tem sensibilidade para estética, atenção aos detalhes e gosta de criar experiências que sejam bonitas, claras e fáceis de usar.',
 'Designer de UX, designer de UI, pesquisador(a) de usuário, designer de produto, designer de interação.',
 'Estude princípios de usabilidade e design visual, aprenda uma ferramenta como o Figma, analise o design dos aplicativos que você usa e crie protótipos de telas para o portfólio.',
 'area06.jpg'
),
(
 7,
 'DevOps e Computação em Nuvem',
 'Você gosta de automatizar o que é repetitivo e de fazer tudo funcionar de forma fluida entre o desenvolvimento e o ambiente real. Se sente bem otimizando processos e colocando sistemas no ar com segurança.',
 'Engenheiro(a) DevOps, engenheiro(a) de nuvem, SRE (engenheiro(a) de confiabilidade), analista de infraestrutura em nuvem.',
 'Aprenda Linux e Git, estude conceitos de nuvem em provedores como AWS, Azure ou Google Cloud, conheça Docker e automação de entregas (CI/CD) e publique projetos próprios online.',
 'area07.jpg'
),
(
 8,
 'Robótica e Internet das Coisas (IoT)',
 'Você gosta de ver a tecnologia sair da tela e interagir com o mundo físico. Curte montar, testar e fazer sensores, motores e circuitos funcionarem, misturando eletrônica e programação.',
 'Engenheiro(a) de robótica, desenvolvedor(a) de sistemas embarcados, especialista em IoT, técnico(a) em automação.',
 'Comece com Arduino ou ESP32, aprenda noções de eletrônica básica, programe em C ou Python para microcontroladores e monte projetos simples, como um sensor de temperatura conectado.',
 'area08.jpg'
);

-- -----------------------------------------------------
-- As 15 perguntas (ids de 1 a 15)
-- -----------------------------------------------------
INSERT INTO pergunta (id, numero, enunciado, imagem) VALUES
(1, 1, 'O Wi-Fi da sua casa está lento e todo mundo reclama. O que você faz primeiro?', 'pergunta01.jpg'),
(2, 2, 'Sua família tem milhares de fotos e documentos espalhados em celulares, pen drives e computadores antigos. Qual é o seu plano?', 'pergunta02.jpg'),
(3, 3, 'Seu grupo de amigos vai organizar um campeonato de jogos online com 50 pessoas. Qual tarefa você escolhe?', 'pergunta03.jpg'),
(4, 4, 'Você quer deixar o seu quarto mais "inteligente" e confortável. Por onde começa?', 'pergunta04.jpg'),
(5, 5, 'Seu professor liberou um projeto livre de uma semana. Qual ideia mais te empolga?', 'pergunta05.jpg'),
(6, 6, 'Um amigo abriu uma pequena loja e não sabe se as vendas estão indo bem. Como você ajuda?', 'pergunta06.jpg'),
(7, 7, 'Sua escola vai lançar um portal de inscrições para um grande evento, com milhares de acessos. Qual parte você quer cuidar?', 'pergunta07.jpg'),
(8, 8, 'O sistema de notas da escola fica lento justamente no dia da prova. O que você faz?', 'pergunta08.jpg'),
(9, 9, 'Sua turma decidiu criar uma rede social privada só para a sala. Qual tarefa você assume?', 'pergunta09.jpg'),
(10, 10, 'Você vai a uma feira de ciências apresentar um projeto de tecnologia. O que leva?', 'pergunta10.jpg'),
(11, 11, 'Um clube esportivo quer acompanhar o desempenho dos atletas ao longo do ano. Qual é a sua contribuição?', 'pergunta11.jpg'),
(12, 12, 'Uma pequena fazenda quer modernizar a irrigação e o controle das estufas, com tudo conectado. Qual parte fica com você?', 'pergunta12.jpg'),
(13, 13, 'Seu bairro quer acompanhar a qualidade do ar, esquina por esquina. O que você propõe?', 'pergunta13.jpg'),
(14, 14, 'Uma empresa de entregas cresceu rápido e a tecnologia dela começou a dar problemas. Por onde você começa?', 'pergunta14.jpg'),
(15, 15, 'Uma ONG quer colocar o seu trabalho na internet e receber doações. Qual papel você assume?', 'pergunta15.jpg');

-- -----------------------------------------------------
-- As 60 alternativas (id = (número da pergunta - 1) x 4 + posição)
-- -----------------------------------------------------
INSERT INTO alternativa (id, pergunta_id, ordem, texto) VALUES
(1, 1, 1, 'Verifico os cabos, reinicio o roteador e confiro como cada aparelho está conectado.'),
(2, 1, 2, 'Confiro quais aparelhos estão usando a rede e se tem algum desconhecido conectado.'),
(3, 1, 3, 'Escrevo um pequeno programa que mede a velocidade da internet de hora em hora e guarda os resultados.'),
(4, 1, 4, 'Anoto os horários mais lentos e comparo com o uso da casa para descobrir um padrão.'),

(5, 2, 1, 'Configuro um backup automático na nuvem que roda sozinho toda semana.'),
(6, 2, 2, 'Crio um catálogo organizado, com regras claras de nome e pasta, para achar qualquer arquivo em segundos.'),
(7, 2, 3, 'Desenho um jeito bonito e simples de navegar pelas fotos, para até os avós acharem tudo sozinhos.'),
(8, 2, 4, 'Monto um mini servidor caseiro, com uma placa pequena e um disco, que guarda tudo em casa.'),

(9, 3, 1, 'Cuido para ninguém trapacear nem invadir as contas dos jogadores.'),
(10, 3, 2, 'Programo o site de inscrições e o placar do campeonato.'),
(11, 3, 3, 'Preparo os servidores para o jogo aguentar 50 pessoas ao mesmo tempo sem cair.'),
(12, 3, 4, 'Organizo as inscrições, os resultados e os dados de cada jogador, sem nada duplicado ou perdido.'),

(13, 4, 1, 'Monto sensores e motores: luz que acende com movimento e cortina que abre sozinha.'),
(14, 4, 2, 'Garanto que cada aparelho tenha boa conexão em todos os cantos do quarto.'),
(15, 4, 3, 'Analiso minha rotina de sono e estudo para descobrir o que o quarto deveria fazer sozinho.'),
(16, 4, 4, 'Desenho como seria usar tudo isso, com painéis e botões simples e agradáveis.'),

(17, 5, 1, 'Redesenhar o aplicativo de uma empresa que tem uma tela confusa, deixando tudo claro e agradável.'),
(18, 5, 2, 'Construir um carrinho que desvia de obstáculos sozinho.'),
(19, 5, 3, 'Criar um jogo simples, com personagens e fases.'),
(20, 5, 4, 'Montar uma caça ao tesouro digital, com pistas escondidas e códigos secretos.'),

(21, 6, 1, 'Instalo um sensor na porta que conta quantas pessoas entram na loja por dia.'),
(22, 6, 2, 'Crio um pequeno sistema de caixa para registrar cada venda de forma rápida.'),
(23, 6, 3, 'Junto as vendas dos últimos meses e procuro padrões: o que vende mais, em que dias e em que época.'),
(24, 6, 4, 'Organizo vendas, clientes e estoque em tabelas ligadas entre si, para consultar qualquer informação sem confusão.'),

(25, 7, 1, 'Observo pessoas tentando se inscrever e ajusto as telas até ninguém ficar perdido.'),
(26, 7, 2, 'Testo o portal procurando falhas por onde alguém mal-intencionado poderia entrar.'),
(27, 7, 3, 'Planejo como a rede da escola vai suportar tantos acessos ao mesmo tempo.'),
(28, 7, 4, 'Automatizo a publicação do portal, para atualizá-lo sem tirá-lo do ar.'),

(29, 8, 1, 'Reviso as consultas e a organização das tabelas do banco, para a busca das notas ficar mais rápida.'),
(30, 8, 2, 'Configuro o sistema para ganhar mais capacidade sozinho quando muita gente acessa ao mesmo tempo.'),
(31, 8, 3, 'Analiso os registros de acesso para entender em que horários e ações o sistema mais pesa.'),
(32, 8, 4, 'Verifico se a rede da escola está congestionada e se algum equipamento está falhando.'),

(33, 9, 1, 'Programo os perfis, as postagens e as curtidas.'),
(34, 9, 2, 'Treino um recomendador que sugere pessoas e grupos a partir dos interesses de cada um.'),
(35, 9, 3, 'Crio regras de privacidade e proteção de senhas para que só a turma tenha acesso.'),
(36, 9, 4, 'Cuido para o servidor da turma ficar acessível de qualquer lugar e com boa velocidade.'),

(37, 10, 1, 'Um sistema que se atualiza e publica sozinho sempre que alguém muda alguma coisa.'),
(38, 10, 2, 'Uma coleção organizada de dados da escola, mostrando como transformá-los em informação útil.'),
(39, 10, 3, 'Um robô ou uma maquete com sensores que reagem a quem passa.'),
(40, 10, 4, 'O estande e a apresentação mais bonitos e fáceis de entender da feira.'),

(41, 11, 1, 'Desenho painéis visuais em que qualquer treinador entende o desempenho de relance.'),
(42, 11, 2, 'Analiso as estatísticas dos treinos e jogos, e os dados de relógios esportivos, para prever quem está perto de uma queda de rendimento.'),
(43, 11, 3, 'Programo um aplicativo em que os treinadores registram os resultados na hora.'),
(44, 11, 4, 'Estruturo um banco com atletas, treinos, jogos e lesões, ligando tudo para nada se perder.'),

(45, 12, 1, 'Construo os sensores de umidade e temperatura e as válvulas que abrem sozinhas.'),
(46, 12, 2, 'Garanto que só pessoas autorizadas consigam controlar as bombas e as estufas.'),
(47, 12, 3, 'Monto, na nuvem, o ambiente que recebe os dados e se atualiza sozinho quando há melhorias.'),
(48, 12, 4, 'Planejo a rede sem fio que vai cobrir toda a fazenda, inclusive os cantos mais distantes.'),

(49, 13, 1, 'Programo o site público onde os moradores acompanham o ar em tempo real.'),
(50, 13, 2, 'Defino como as estações enviam os dados com segurança e sem falhar, mesmo com sinal fraco.'),
(51, 13, 3, 'Monto estações pequenas, com sensores que medem o ar em cada esquina.'),
(52, 13, 4, 'Cruzo as medições com o clima e o trânsito para descobrir o que mais piora o ar.'),

(53, 14, 1, 'Protejo os dados dos clientes e crio um plano para o caso de um vazamento.'),
(54, 14, 2, 'Uso o histórico de entregas para prever os horários de maior movimento e planejar melhor as rotas.'),
(55, 14, 3, 'Reorganizo o banco de dados para guardar pedidos, entregadores e rotas sem repetição e com rapidez.'),
(56, 14, 4, 'Automatizo os testes e as publicações, para novas funções chegarem ao ar sem sustos.'),

(57, 15, 1, 'Desenho um site acolhedor e simples, em que doar leve só alguns cliques.'),
(58, 15, 2, 'Organizo o cadastro de doadores, voluntários e doações para tudo ficar fácil de consultar.'),
(59, 15, 3, 'Monto uma rede estável na sede da ONG, para o trabalho do dia a dia não depender de sorte.'),
(60, 15, 4, 'Coloco o site no ar na nuvem, com backup automático e atualizações sem tirá-lo do ar.');

-- -----------------------------------------------------
-- Pontuação: (alternativa, área, pontos)
-- 2 pontos para a área principal e 1 para uma área de apoio
-- -----------------------------------------------------
INSERT INTO pontuacao_alternativa (alternativa_id, area_id, pontos) VALUES
-- Pergunta 1
(1, 4, 2),
(2, 3, 2), (2, 4, 1),
(3, 1, 2), (3, 2, 1),
(4, 2, 2),
-- Pergunta 2
(5, 7, 2), (5, 3, 1),
(6, 5, 2),
(7, 6, 2),
(8, 8, 2), (8, 4, 1),
-- Pergunta 3
(9, 3, 2), (9, 4, 1),
(10, 1, 2), (10, 6, 1),
(11, 7, 2), (11, 4, 1),
(12, 5, 2), (12, 2, 1),
-- Pergunta 4
(13, 8, 2), (13, 1, 1),
(14, 4, 2), (14, 3, 1),
(15, 2, 2), (15, 8, 1),
(16, 6, 2), (16, 1, 1),
-- Pergunta 5
(17, 6, 2),
(18, 8, 2),
(19, 1, 2),
(20, 3, 2),
-- Pergunta 6
(21, 8, 2),
(22, 1, 2), (22, 6, 1),
(23, 2, 2),
(24, 5, 2),
-- Pergunta 7
(25, 6, 2), (25, 2, 1),
(26, 3, 2),
(27, 4, 2),
(28, 7, 2), (28, 1, 1),
-- Pergunta 8
(29, 5, 2), (29, 1, 1),
(30, 7, 2), (30, 1, 1),
(31, 2, 2),
(32, 4, 2), (32, 3, 1),
-- Pergunta 9
(33, 1, 2), (33, 6, 1),
(34, 2, 2), (34, 5, 1),
(35, 3, 2),
(36, 4, 2), (36, 7, 1),
-- Pergunta 10
(37, 7, 2), (37, 1, 1),
(38, 5, 2), (38, 2, 1),
(39, 8, 2), (39, 1, 1),
(40, 6, 2),
-- Pergunta 11
(41, 6, 2),
(42, 2, 2), (42, 8, 1),
(43, 1, 2),
(44, 5, 2),
-- Pergunta 12
(45, 8, 2), (45, 1, 1),
(46, 3, 2),
(47, 7, 2), (47, 2, 1),
(48, 4, 2),
-- Pergunta 13
(49, 1, 2), (49, 6, 1),
(50, 4, 2), (50, 3, 1),
(51, 8, 2),
(52, 2, 2), (52, 5, 1),
-- Pergunta 14
(53, 3, 2),
(54, 2, 2),
(55, 5, 2), (55, 1, 1),
(56, 7, 2), (56, 1, 1),
-- Pergunta 15
(57, 6, 2), (57, 1, 1),
(58, 5, 2), (58, 2, 1),
(59, 4, 2), (59, 3, 1),
(60, 7, 2), (60, 3, 1);