CREATE DATABASE  IF NOT EXISTS `mindtrace` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `mindtrace`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: mindtrace
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `alternativa`
--

DROP TABLE IF EXISTS `alternativa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `alternativa` (
  `id` int NOT NULL AUTO_INCREMENT,
  `pergunta_id` int NOT NULL,
  `ordem` int NOT NULL,
  `texto` text COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `pergunta_id` (`pergunta_id`,`ordem`),
  CONSTRAINT `alternativa_ibfk_1` FOREIGN KEY (`pergunta_id`) REFERENCES `pergunta` (`id`) ON DELETE CASCADE,
  CONSTRAINT `alternativa_chk_1` CHECK ((`ordem` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alternativa`
--

LOCK TABLES `alternativa` WRITE;
/*!40000 ALTER TABLE `alternativa` DISABLE KEYS */;
INSERT INTO `alternativa` VALUES (1,1,1,'Verifico os cabos, reinicio o roteador e confiro como cada aparelho está conectado.'),(2,1,2,'Confiro quais aparelhos estão usando a rede e se tem algum desconhecido conectado.'),(3,1,3,'Escrevo um pequeno programa que mede a velocidade da internet de hora em hora e guarda os resultados.'),(4,1,4,'Anoto os horários mais lentos e comparo com o uso da casa para descobrir um padrão.'),(5,2,1,'Configuro um backup automático na nuvem que roda sozinho toda semana.'),(6,2,2,'Crio um catálogo organizado, com regras claras de nome e pasta, para achar qualquer arquivo em segundos.'),(7,2,3,'Desenho um jeito bonito e simples de navegar pelas fotos, para até os avós acharem tudo sozinhos.'),(8,2,4,'Monto um mini servidor caseiro, com uma placa pequena e um disco, que guarda tudo em casa.'),(9,3,1,'Cuido para ninguém trapacear nem invadir as contas dos jogadores.'),(10,3,2,'Programo o site de inscrições e o placar do campeonato.'),(11,3,3,'Preparo os servidores para o jogo aguentar 50 pessoas ao mesmo tempo sem cair.'),(12,3,4,'Organizo as inscrições, os resultados e os dados de cada jogador, sem nada duplicado ou perdido.'),(13,4,1,'Monto sensores e motores: luz que acende com movimento e cortina que abre sozinha.'),(14,4,2,'Garanto que cada aparelho tenha boa conexão em todos os cantos do quarto.'),(15,4,3,'Analiso minha rotina de sono e estudo para descobrir o que o quarto deveria fazer sozinho.'),(16,4,4,'Desenho como seria usar tudo isso, com painéis e botões simples e agradáveis.'),(17,5,1,'Redesenhar o aplicativo de uma empresa que tem uma tela confusa, deixando tudo claro e agradável.'),(18,5,2,'Construir um carrinho que desvia de obstáculos sozinho.'),(19,5,3,'Criar um jogo simples, com personagens e fases.'),(20,5,4,'Montar uma caça ao tesouro digital, com pistas escondidas e códigos secretos.'),(21,6,1,'Instalo um sensor na porta que conta quantas pessoas entram na loja por dia.'),(22,6,2,'Crio um pequeno sistema de caixa para registrar cada venda de forma rápida.'),(23,6,3,'Junto as vendas dos últimos meses e procuro padrões: o que vende mais, em que dias e em que época.'),(24,6,4,'Organizo vendas, clientes e estoque em tabelas ligadas entre si, para consultar qualquer informação sem confusão.'),(25,7,1,'Observo pessoas tentando se inscrever e ajusto as telas até ninguém ficar perdido.'),(26,7,2,'Testo o portal procurando falhas por onde alguém mal-intencionado poderia entrar.'),(27,7,3,'Planejo como a rede da escola vai suportar tantos acessos ao mesmo tempo.'),(28,7,4,'Automatizo a publicação do portal, para atualizá-lo sem tirá-lo do ar.'),(29,8,1,'Reviso as consultas e a organização das tabelas do banco, para a busca das notas ficar mais rápida.'),(30,8,2,'Configuro o sistema para ganhar mais capacidade sozinho quando muita gente acessa ao mesmo tempo.'),(31,8,3,'Analiso os registros de acesso para entender em que horários e ações o sistema mais pesa.'),(32,8,4,'Verifico se a rede da escola está congestionada e se algum equipamento está falhando.'),(33,9,1,'Programo os perfis, as postagens e as curtidas.'),(34,9,2,'Treino um recomendador que sugere pessoas e grupos a partir dos interesses de cada um.'),(35,9,3,'Crio regras de privacidade e proteção de senhas para que só a turma tenha acesso.'),(36,9,4,'Cuido para o servidor da turma ficar acessível de qualquer lugar e com boa velocidade.'),(37,10,1,'Um sistema que se atualiza e publica sozinho sempre que alguém muda alguma coisa.'),(38,10,2,'Uma coleção organizada de dados da escola, mostrando como transformá-los em informação útil.'),(39,10,3,'Um robô ou uma maquete com sensores que reagem a quem passa.'),(40,10,4,'O estande e a apresentação mais bonitos e fáceis de entender da feira.'),(41,11,1,'Desenho painéis visuais em que qualquer treinador entende o desempenho de relance.'),(42,11,2,'Analiso as estatísticas dos treinos e jogos, e os dados de relógios esportivos, para prever quem está perto de uma queda de rendimento.'),(43,11,3,'Programo um aplicativo em que os treinadores registram os resultados na hora.'),(44,11,4,'Estruturo um banco com atletas, treinos, jogos e lesões, ligando tudo para nada se perder.'),(45,12,1,'Construo os sensores de umidade e temperatura e as válvulas que abrem sozinhas.'),(46,12,2,'Garanto que só pessoas autorizadas consigam controlar as bombas e as estufas.'),(47,12,3,'Monto, na nuvem, o ambiente que recebe os dados e se atualiza sozinho quando há melhorias.'),(48,12,4,'Planejo a rede sem fio que vai cobrir toda a fazenda, inclusive os cantos mais distantes.'),(49,13,1,'Programo o site público onde os moradores acompanham o ar em tempo real.'),(50,13,2,'Defino como as estações enviam os dados com segurança e sem falhar, mesmo com sinal fraco.'),(51,13,3,'Monto estações pequenas, com sensores que medem o ar em cada esquina.'),(52,13,4,'Cruzo as medições com o clima e o trânsito para descobrir o que mais piora o ar.'),(53,14,1,'Protejo os dados dos clientes e crio um plano para o caso de um vazamento.'),(54,14,2,'Uso o histórico de entregas para prever os horários de maior movimento e planejar melhor as rotas.'),(55,14,3,'Reorganizo o banco de dados para guardar pedidos, entregadores e rotas sem repetição e com rapidez.'),(56,14,4,'Automatizo os testes e as publicações, para novas funções chegarem ao ar sem sustos.'),(57,15,1,'Desenho um site acolhedor e simples, em que doar leve só alguns cliques.'),(58,15,2,'Organizo o cadastro de doadores, voluntários e doações para tudo ficar fácil de consultar.'),(59,15,3,'Monto uma rede estável na sede da ONG, para o trabalho do dia a dia não depender de sorte.'),(60,15,4,'Coloco o site no ar na nuvem, com backup automático e atualizações sem tirá-lo do ar.');
/*!40000 ALTER TABLE `alternativa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `area`
--

DROP TABLE IF EXISTS `area`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `area` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descricao_perfil` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `profissoes` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `sugestoes_estudo` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `imagem` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nome` (`nome`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `area`
--

LOCK TABLES `area` WRITE;
/*!40000 ALTER TABLE `area` DISABLE KEYS */;
INSERT INTO `area` VALUES (1,'Desenvolvimento de Software','Você gosta de transformar ideias em algo que funciona. Curte resolver problemas passo a passo, enxergar a lógica por trás das coisas e ver o resultado do seu trabalho ganhar vida em um aplicativo ou site.','Desenvolvedor(a) web, desenvolvedor(a) mobile, engenheiro(a) de software, desenvolvedor(a) de jogos.','Pratique lógica de programação, aprenda uma linguagem como JavaScript, Python ou Java, estude Git e GitHub e monte pequenos projetos para o seu portfólio.','area01.jpg'),(2,'Ciência de Dados e Inteligência Artificial','Você é movido pela curiosidade e gosta de encontrar padrões escondidos nos números. Prefere entender o porquê das coisas com base em evidências e se anima com a ideia de ensinar máquinas a aprender.','Cientista de dados, analista de dados, engenheiro(a) de machine learning, especialista em inteligência artificial.','Estude estatística básica, Python (com bibliotecas de análise e visualização de dados) e SQL, explore conjuntos de dados públicos e conheça as noções iniciais de aprendizado de máquina.','area02.jpg'),(3,'Cibersegurança','Você tem um olhar desconfiado e investigativo, daqueles que pensam em como as coisas poderiam falhar. Gosta de proteger o que importa e de resolver desafios como quem monta um quebra-cabeça.','Analista de segurança, pentester (profissional de testes de invasão), analista de resposta a incidentes, especialista em segurança da informação.','Aprenda fundamentos de redes e de Linux, estude os princípios de segurança da informação e pratique em plataformas de desafios para iniciantes, sempre em ambientes autorizados.','area03.jpg'),(4,'Redes e Infraestrutura','Você gosta de entender como tudo se conecta por baixo dos panos. Valoriza sistemas estáveis, organizados e funcionando sem que ninguém perceba, e se sente bem resolvendo problemas de conexão e de equipamentos.','Administrador(a) de redes, analista de infraestrutura, técnico(a) de suporte, administrador(a) de sistemas.','Estude como funcionam endereços IP, roteadores e protocolos, pratique com simuladores de rede, aprenda Linux e Windows Server e conheça as certificações iniciais da área.','area04.jpg'),(5,'Banco de Dados e Engenharia de Dados','Você gosta de organização e de ver informação bem estruturada. Tem prazer em construir a base sólida que sustenta sistemas inteiros, garantindo que os dados estejam certos, seguros e fáceis de encontrar.','Administrador(a) de banco de dados (DBA), engenheiro(a) de dados, analista de BI, arquiteto(a) de dados.','Domine SQL e modelagem relacional, estude um banco como MySQL ou PostgreSQL, conheça conceitos de ETL e pipelines de dados e pratique modelando bancos para situações reais.','area05.jpg'),(6,'UX/UI e Design Digital','Você pensa nas pessoas por trás da tela. Tem sensibilidade para estética, atenção aos detalhes e gosta de criar experiências que sejam bonitas, claras e fáceis de usar.','Designer de UX, designer de UI, pesquisador(a) de usuário, designer de produto, designer de interação.','Estude princípios de usabilidade e design visual, aprenda uma ferramenta como o Figma, analise o design dos aplicativos que você usa e crie protótipos de telas para o portfólio.','area06.jpg'),(7,'DevOps e Computação em Nuvem','Você gosta de automatizar o que é repetitivo e de fazer tudo funcionar de forma fluida entre o desenvolvimento e o ambiente real. Se sente bem otimizando processos e colocando sistemas no ar com segurança.','Engenheiro(a) DevOps, engenheiro(a) de nuvem, SRE (engenheiro(a) de confiabilidade), analista de infraestrutura em nuvem.','Aprenda Linux e Git, estude conceitos de nuvem em provedores como AWS, Azure ou Google Cloud, conheça Docker e automação de entregas (CI/CD) e publique projetos próprios online.','area07.jpg'),(8,'Robótica e Internet das Coisas (IoT)','Você gosta de ver a tecnologia sair da tela e interagir com o mundo físico. Curte montar, testar e fazer sensores, motores e circuitos funcionarem, misturando eletrônica e programação.','Engenheiro(a) de robótica, desenvolvedor(a) de sistemas embarcados, especialista em IoT, técnico(a) em automação.','Comece com Arduino ou ESP32, aprenda noções de eletrônica básica, programe em C ou Python para microcontroladores e monte projetos simples, como um sensor de temperatura conectado.','area08.jpg');
/*!40000 ALTER TABLE `area` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pergunta`
--

DROP TABLE IF EXISTS `pergunta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pergunta` (
  `id` int NOT NULL AUTO_INCREMENT,
  `numero` int NOT NULL,
  `enunciado` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `imagem` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `numero` (`numero`),
  CONSTRAINT `pergunta_chk_1` CHECK ((`numero` between 1 and 15))
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pergunta`
--

LOCK TABLES `pergunta` WRITE;
/*!40000 ALTER TABLE `pergunta` DISABLE KEYS */;
INSERT INTO `pergunta` VALUES (1,1,'O Wi-Fi da sua casa está lento e todo mundo reclama. O que você faz primeiro?','pergunta01.jpg'),(2,2,'Sua família tem milhares de fotos e documentos espalhados em celulares, pen drives e computadores antigos. Qual é o seu plano?','pergunta02.jpg'),(3,3,'Seu grupo de amigos vai organizar um campeonato de jogos online com 50 pessoas. Qual tarefa você escolhe?','pergunta03.jpg'),(4,4,'Você quer deixar o seu quarto mais \"inteligente\" e confortável. Por onde começa?','pergunta04.jpg'),(5,5,'Seu professor liberou um projeto livre de uma semana. Qual ideia mais te empolga?','pergunta05.jpg'),(6,6,'Um amigo abriu uma pequena loja e não sabe se as vendas estão indo bem. Como você ajuda?','pergunta06.jpg'),(7,7,'Sua escola vai lançar um portal de inscrições para um grande evento, com milhares de acessos. Qual parte você quer cuidar?','pergunta07.jpg'),(8,8,'O sistema de notas da escola fica lento justamente no dia da prova. O que você faz?','pergunta08.jpg'),(9,9,'Sua turma decidiu criar uma rede social privada só para a sala. Qual tarefa você assume?','pergunta09.jpg'),(10,10,'Você vai a uma feira de ciências apresentar um projeto de tecnologia. O que leva?','pergunta10.jpg'),(11,11,'Um clube esportivo quer acompanhar o desempenho dos atletas ao longo do ano. Qual é a sua contribuição?','pergunta11.jpg'),(12,12,'Uma pequena fazenda quer modernizar a irrigação e o controle das estufas, com tudo conectado. Qual parte fica com você?','pergunta12.jpg'),(13,13,'Seu bairro quer acompanhar a qualidade do ar, esquina por esquina. O que você propõe?','pergunta13.jpg'),(14,14,'Uma empresa de entregas cresceu rápido e a tecnologia dela começou a dar problemas. Por onde você começa?','pergunta14.jpg'),(15,15,'Uma ONG quer colocar o seu trabalho na internet e receber doações. Qual papel você assume?','pergunta15.jpg');
/*!40000 ALTER TABLE `pergunta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pontuacao_alternativa`
--

DROP TABLE IF EXISTS `pontuacao_alternativa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pontuacao_alternativa` (
  `alternativa_id` int NOT NULL,
  `area_id` int NOT NULL,
  `pontos` int NOT NULL,
  PRIMARY KEY (`alternativa_id`,`area_id`),
  KEY `area_id` (`area_id`),
  CONSTRAINT `pontuacao_alternativa_ibfk_1` FOREIGN KEY (`alternativa_id`) REFERENCES `alternativa` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pontuacao_alternativa_ibfk_2` FOREIGN KEY (`area_id`) REFERENCES `area` (`id`),
  CONSTRAINT `pontuacao_alternativa_chk_1` CHECK ((`pontos` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pontuacao_alternativa`
--

LOCK TABLES `pontuacao_alternativa` WRITE;
/*!40000 ALTER TABLE `pontuacao_alternativa` DISABLE KEYS */;
INSERT INTO `pontuacao_alternativa` VALUES (1,4,2),(2,3,2),(2,4,1),(3,1,2),(3,2,1),(4,2,2),(5,3,1),(5,7,2),(6,5,2),(7,6,2),(8,4,1),(8,8,2),(9,3,2),(9,4,1),(10,1,2),(10,6,1),(11,4,1),(11,7,2),(12,2,1),(12,5,2),(13,1,1),(13,8,2),(14,3,1),(14,4,2),(15,2,2),(15,8,1),(16,1,1),(16,6,2),(17,6,2),(18,8,2),(19,1,2),(20,3,2),(21,8,2),(22,1,2),(22,6,1),(23,2,2),(24,5,2),(25,2,1),(25,6,2),(26,3,2),(27,4,2),(28,1,1),(28,7,2),(29,1,1),(29,5,2),(30,1,1),(30,7,2),(31,2,2),(32,3,1),(32,4,2),(33,1,2),(33,6,1),(34,2,2),(34,5,1),(35,3,2),(36,4,2),(36,7,1),(37,1,1),(37,7,2),(38,2,1),(38,5,2),(39,1,1),(39,8,2),(40,6,2),(41,6,2),(42,2,2),(42,8,1),(43,1,2),(44,5,2),(45,1,1),(45,8,2),(46,3,2),(47,2,1),(47,7,2),(48,4,2),(49,1,2),(49,6,1),(50,3,1),(50,4,2),(51,8,2),(52,2,2),(52,5,1),(53,3,2),(54,2,2),(55,1,1),(55,5,2),(56,1,1),(56,7,2),(57,1,1),(57,6,2),(58,2,1),(58,5,2),(59,3,1),(59,4,2),(60,3,1),(60,7,2);
/*!40000 ALTER TABLE `pontuacao_alternativa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `resposta`
--

DROP TABLE IF EXISTS `resposta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resposta` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tentativa_id` int NOT NULL,
  `pergunta_id` int NOT NULL,
  `alternativa_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tentativa_id` (`tentativa_id`,`pergunta_id`),
  KEY `pergunta_id` (`pergunta_id`),
  KEY `alternativa_id` (`alternativa_id`),
  CONSTRAINT `resposta_ibfk_1` FOREIGN KEY (`tentativa_id`) REFERENCES `tentativa` (`id`) ON DELETE CASCADE,
  CONSTRAINT `resposta_ibfk_2` FOREIGN KEY (`pergunta_id`) REFERENCES `pergunta` (`id`),
  CONSTRAINT `resposta_ibfk_3` FOREIGN KEY (`alternativa_id`) REFERENCES `alternativa` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=91 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `resposta`
--

LOCK TABLES `resposta` WRITE;
/*!40000 ALTER TABLE `resposta` DISABLE KEYS */;
INSERT INTO `resposta` VALUES (1,2,1,1),(2,2,2,5),(3,2,3,9),(4,2,4,13),(5,2,5,17),(6,2,6,21),(7,2,7,25),(8,2,8,29),(9,2,9,33),(10,2,10,37),(11,2,11,41),(12,2,12,45),(13,2,13,49),(14,2,14,53),(15,2,15,57),(16,5,1,1),(17,5,2,7),(18,5,3,12),(19,5,4,15),(20,5,5,18),(21,5,6,22),(22,5,7,25),(23,5,8,29),(24,5,9,35),(25,5,10,37),(26,5,11,43),(27,5,12,46),(28,5,13,50),(29,5,14,54),(30,5,15,60),(31,6,1,2),(32,6,2,6),(33,6,3,12),(34,6,4,15),(35,6,5,19),(36,6,6,23),(37,6,7,28),(38,6,8,30),(39,6,9,35),(40,6,10,39),(41,6,11,42),(42,6,12,45),(43,6,13,50),(44,6,14,55),(45,6,15,60),(46,7,1,1),(47,7,2,6),(48,7,3,9),(49,7,4,15),(50,7,5,20),(51,7,6,23),(52,7,7,28),(53,7,8,30),(54,7,9,33),(55,7,10,38),(56,7,11,41),(57,7,12,45),(58,7,13,51),(59,7,14,54),(60,7,15,59),(61,8,1,1),(62,8,2,5),(63,8,3,9),(64,8,4,15),(65,8,5,19),(66,8,6,23),(67,8,7,27),(68,8,8,30),(69,8,9,34),(70,8,10,39),(71,8,11,42),(72,8,12,45),(73,8,13,49),(74,8,14,54),(75,8,15,58),(76,9,1,3),(77,9,2,6),(78,9,3,10),(79,9,4,13),(80,9,5,17),(81,9,6,22),(82,9,7,26),(83,9,8,30),(84,9,9,33),(85,9,10,38),(86,9,11,42),(87,9,12,46),(88,9,13,50),(89,9,14,53),(90,9,15,58);
/*!40000 ALTER TABLE `resposta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `resultado`
--

DROP TABLE IF EXISTS `resultado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resultado` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tentativa_id` int NOT NULL,
  `area_id` int NOT NULL,
  `pontuacao` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tentativa_id` (`tentativa_id`,`area_id`),
  KEY `area_id` (`area_id`),
  CONSTRAINT `resultado_ibfk_1` FOREIGN KEY (`tentativa_id`) REFERENCES `tentativa` (`id`) ON DELETE CASCADE,
  CONSTRAINT `resultado_ibfk_2` FOREIGN KEY (`area_id`) REFERENCES `area` (`id`),
  CONSTRAINT `resultado_chk_1` CHECK ((`pontuacao` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=91 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `resultado`
--

LOCK TABLES `resultado` WRITE;
/*!40000 ALTER TABLE `resultado` DISABLE KEYS */;
INSERT INTO `resultado` VALUES (1,2,1,9),(2,2,2,1),(3,2,3,5),(4,2,4,3),(5,2,5,2),(6,2,6,10),(7,2,7,4),(8,2,8,6),(16,5,1,6),(17,5,2,6),(18,5,3,6),(19,5,4,4),(20,5,5,4),(21,5,6,5),(22,5,7,4),(23,5,8,3),(31,6,1,7),(32,6,2,7),(33,6,3,6),(34,6,4,3),(35,6,5,6),(36,6,6,0),(37,6,7,6),(38,6,8,6),(46,7,1,5),(47,7,2,7),(48,7,3,5),(49,7,4,5),(50,7,5,4),(51,7,6,3),(52,7,7,4),(53,7,8,5),(61,8,1,7),(62,8,2,11),(63,8,3,3),(64,8,4,5),(65,8,5,3),(66,8,6,1),(67,8,7,4),(68,8,8,6),(76,9,1,10),(77,9,2,5),(78,9,3,7),(79,9,4,2),(80,9,5,6),(81,9,6,5),(82,9,7,2),(83,9,8,3);
/*!40000 ALTER TABLE `resultado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tentativa`
--

DROP TABLE IF EXISTS `tentativa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tentativa` (
  `id` int NOT NULL AUTO_INCREMENT,
  `usuario_id` int NOT NULL,
  `data_conclusao` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `usuario_id` (`usuario_id`),
  CONSTRAINT `tentativa_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuario` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tentativa`
--

LOCK TABLES `tentativa` WRITE;
/*!40000 ALTER TABLE `tentativa` DISABLE KEYS */;
INSERT INTO `tentativa` VALUES (2,1,'2026-12-05 22:39:22'),(5,1,'2026-12-06 19:03:48'),(6,1,'2026-12-06 19:11:06'),(7,3,'2026-12-06 19:17:58'),(8,1,'2026-12-07 21:33:21'),(9,1,'2026-12-07 22:01:45');
/*!40000 ALTER TABLE `tentativa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `senha_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `data_cadastro` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES (1,'Matheus','matheus927007@gmail.com','$2y$12$BWxQNgGx18bJTG7Wx5qblOaRDf0Ve8BYnzt3eRUPMgmw/NilwYnYC','2026-12-05 22:05:09'),(3,'Lucia','lucialima@gmail.com','$2y$12$nz/l8VCNhsVcw9XXbM3rceUwWu07yYZXZxWUJZGoGcsaSkwjMhFje','2026-12-06 19:17:58');
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `vw_maximo_area`
--

DROP TABLE IF EXISTS `vw_maximo_area`;
/*!50001 DROP VIEW IF EXISTS `vw_maximo_area`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_maximo_area` AS SELECT 
 1 AS `area_id`,
 1 AS `maximo`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_resultado_principal`
--

DROP TABLE IF EXISTS `vw_resultado_principal`;
/*!50001 DROP VIEW IF EXISTS `vw_resultado_principal`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_resultado_principal` AS SELECT 
 1 AS `tentativa_id`,
 1 AS `usuario_id`,
 1 AS `data_conclusao`,
 1 AS `area_id`,
 1 AS `area`,
 1 AS `pontuacao`,
 1 AS `maximo`,
 1 AS `percentual`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `vw_maximo_area`
--

/*!50001 DROP VIEW IF EXISTS `vw_maximo_area`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_maximo_area` AS select `t`.`area_id` AS `area_id`,sum(`t`.`max_pontos`) AS `maximo` from (select `a`.`pergunta_id` AS `pergunta_id`,`pa`.`area_id` AS `area_id`,max(`pa`.`pontos`) AS `max_pontos` from (`pontuacao_alternativa` `pa` join `alternativa` `a` on((`a`.`id` = `pa`.`alternativa_id`))) group by `a`.`pergunta_id`,`pa`.`area_id`) `t` group by `t`.`area_id` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_resultado_principal`
--

/*!50001 DROP VIEW IF EXISTS `vw_resultado_principal`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_resultado_principal` AS select `x`.`tentativa_id` AS `tentativa_id`,`x`.`usuario_id` AS `usuario_id`,`x`.`data_conclusao` AS `data_conclusao`,`x`.`area_id` AS `area_id`,`x`.`area` AS `area`,`x`.`pontuacao` AS `pontuacao`,`x`.`maximo` AS `maximo`,`x`.`percentual` AS `percentual` from (select `te`.`id` AS `tentativa_id`,`te`.`usuario_id` AS `usuario_id`,`te`.`data_conclusao` AS `data_conclusao`,`ar`.`id` AS `area_id`,`ar`.`nome` AS `area`,`r`.`pontuacao` AS `pontuacao`,`m`.`maximo` AS `maximo`,round(((`r`.`pontuacao` / `m`.`maximo`) * 100),1) AS `percentual`,row_number() OVER (PARTITION BY `te`.`id` ORDER BY round(((`r`.`pontuacao` / `m`.`maximo`) * 100),1) desc,`r`.`pontuacao` desc,`ar`.`id` )  AS `posicao` from (((`tentativa` `te` join `resultado` `r` on((`r`.`tentativa_id` = `te`.`id`))) join `area` `ar` on((`ar`.`id` = `r`.`area_id`))) join `vw_maximo_area` `m` on((`m`.`area_id` = `r`.`area_id`)))) `x` where (`x`.`posicao` = 1) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-07 22:06:35
