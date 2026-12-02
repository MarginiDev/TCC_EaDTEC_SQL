CREATE DATABASE  IF NOT EXISTS `biblioteca_tcc` /*!40100 DEFAULT CHARACTER SET latin1 */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `biblioteca_tcc`;
-- MySQL dump 10.13  Distrib 8.0.38, for Win64 (x86_64)
--
-- Host: localhost    Database: biblioteca_tcc
-- ------------------------------------------------------
-- Server version	8.0.39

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
-- Table structure for table `cadastro`
--

DROP TABLE IF EXISTS `cadastro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cadastro` (
  `idcadastro` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(45) NOT NULL,
  `email` varchar(100) NOT NULL,
  `telefone` varchar(45) NOT NULL,
  `cpf` varchar(45) NOT NULL,
  `senha` varchar(45) NOT NULL,
  `tipo_usuario` enum('usuario','bibliotecario','gerente') NOT NULL,
  PRIMARY KEY (`idcadastro`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cadastro`
--

LOCK TABLES `cadastro` WRITE;
/*!40000 ALTER TABLE `cadastro` DISABLE KEYS */;
INSERT INTO `cadastro` VALUES (1,'TESTE 1','teste1@gmail.com','11912341234','11111111111','12345','gerente'),(2,'TESTE 2','teste2@gmail.com','11943214321','22222222222','54321','bibliotecario'),(3,'TESTE 3','teste3@gmail.com','11901230123','12312312312','33333','usuario');
/*!40000 ALTER TABLE `cadastro` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `livros`
--

DROP TABLE IF EXISTS `livros`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `livros` (
  `idlivros` int NOT NULL AUTO_INCREMENT,
  `titulo_livro` varchar(45) NOT NULL,
  `editora` varchar(45) NOT NULL,
  `categoria` varchar(45) NOT NULL,
  `numero_paginas` int NOT NULL,
  `ano` int NOT NULL,
  `quantidade` int NOT NULL,
  PRIMARY KEY (`idlivros`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `livros`
--

LOCK TABLES `livros` WRITE;
/*!40000 ALTER TABLE `livros` DISABLE KEYS */;
INSERT INTO `livros` VALUES (1,'Carrie a estranha','objetiva','suspense/terror',200,2003,10),(2,'Outsider','Suma','suspense/terror',528,2018,10),(3,'As outras pessoas','Intriseca','suspense/terror',220,2020,10),(4,'A Ilha','record','suspense/terror',250,2023,10),(5,'O homem de giz','Intriseca','suspense/terror',272,2018,10),(6,'Doutor sono','Suma','suspense/terror',480,2018,10),(7,'Esse verão vai ser diferente','Buzz','romance',312,2024,10),(8,'After','Paralela','romance',528,2014,10),(9,'Mil corações','Intriseca','romance',270,2020,10),(10,'Não se apaixone por mim','Intriseca','romance',281,2018,10),(11,'Um amor nada tradicional','Faro','romance',288,2023,10),(12,'Todos os caminhos me levam a voce','Charme','romance',624,2024,10),(13,'O ultimo elo mortal','Novo Século','aventura',1084,2019,10),(14,'A providencia do fogo','Novo Século','aventura',640,2017,10),(15,'Sombras e ossos','Planeta Minotauro','aventura',288,2021,10),(16,'Além da ilha dos perdidos','Universso dos Livros','aventura',240,2020,10),(17,'As tumbas de Atuaan','Morro Branco','aventura',168,2022,10),(18,'As outras pessoas','HarperCollins','aventura',320,2018,10),(19,'Deu merda','Faro','humor',160,2021,10),(20,'Minha mãe é uma peça','objetiva','humor',152,2020,10),(21,'Piadas nerds','Verus','humor',146,2011,10),(22,'Opusculo','Novo Século','humor',220,2010,10),(23,'O diario do chaves','Pipoca e Nanquim','humor',172,2023,10),(24,'Sou um desastre com as mulheres','SexTante','humor',176,2012,10);
/*!40000 ALTER TABLE `livros` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-09-27 15:52:45

/*===============================================================*/

/*Consulta de tabelas*/
/*describe emprestimo;
select * from emprestimo;
select * from livros;*/

/*===============================================================*/

/*Criação da tabela emprestimo*/

create table emprestimo (
	id_emprestimo int not null auto_increment,
    idcadastro int not null,
    idlivros int not null,
    data_emprestimo timestamp default current_timestamp(),
    data_devolucao date not null,
    devolvido varchar(1) default 'N',
    primary key (id_emprestimo),
    foreign key (idcadastro) references cadastro(idcadastro),
    foreign key (idlivros) references livros(idlivros)
);

/*delete from emprestimo where id_emprestimo = 4; <--Usado para teste na exclusão de empréstimos*/

/*===============================================================*/

/*Trigger para quando houver um empréstimo ou devolução*/

delimiter $$
CREATE DEFINER=`root`@`localhost` TRIGGER `biblioteca_tcc`.`emprestimo_AFTER_INSERT` AFTER INSERT ON `emprestimo` FOR EACH ROW
BEGIN
	update livros
    set quantidade = quantidade - 1
    where idlivros = new.idlivros;
END$$
delimiter ;

delimiter $$
CREATE DEFINER=`root`@`localhost` TRIGGER `biblioteca_tcc`.`emprestimo_AFTER_UPDATE` AFTER UPDATE ON `emprestimo` FOR EACH ROW
BEGIN
	if (old.devolvido = 'N') and (new.devolvido = 'S') then
		update livros
		set quantidade = quantidade + 1
		where idlivros = new.idlivros;
    end if;
END$$
delimiter ;

/*===============================================================*/

/*Stored procedure para o acesso de empréstimos por meio do bibliotecário*/

delimiter $$
create procedure acess_emprest_b()
begin
	select e.id_emprestimo, c.nome, c.email, l.titulo_livro, e.data_emprestimo, e.data_devolucao
    from emprestimo e
    inner join cadastro c on c.idcadastro = e.idcadastro
    inner join livros l on l.idlivros = e.idlivros
	where e.devolvido = 'N';
end $$
delimiter ;

/*call acess_emprest_b; <--Teste também, da consulta da stored procedure acima*/



/*===============================================================*/

/*Stored procedure para o acesso de empréstimos dele por meio do usuário*/

delimiter $$
create procedure acess_emprest_u(in id_do_usuario int)
begin
	select l.titulo_livro, e.data_emprestimo, e.data_devolucao
    from emprestimo e
    inner join livros l on l.idlivros = e.idlivros
	where e.idcadastro = id_do_usuario
    and e.devolvido = 'N';
end $$
delimiter ;

/*call acess_emprest_u(4); <--Teste da stored procedure acima; esse requer um parâmetro do código do usuário, para que no site a consulta seja por meio do id dele*/



/*===============================================================*/

/*Stored procedure para o update do 'N' pra 'S' no empréstimo*/

delimiter $$
create procedure upd_devolvido(in id_do_emprestimo int)
begin
	update emprestimo
	set devolvido = 'S'
	where id_emprestimo = id_do_emprestimo;
end $$
delimiter ;

/*call upd_devolvido(1); <--Teste para alterar de 'N' para 'S' por um id de um empréstimo (nesse caso é o id 1)*/



/*===============================================================*/

/*Stored procedure para a criação de um novo empréstimo*/

delimiter $$
create procedure criar_emprestimo(in id_do_cadastro int, in id_do_livro int, in data_da_devolucao date)
begin
	insert into emprestimo (idcadastro, idlivros, data_devolucao) values (id_do_cadastro, id_do_livro, data_da_devolucao);
end $$
delimiter ;

/*call criar_emprestimo(4, 17, '2024-10-04'); <--Teste de criação de empréstimo*/