-- 1️⃣ CRIAR O BANCO DE DADOS
CREATE DATABASE loja_sapatos;
USE loja_sapatos;

-- 2️⃣ CRIAR AS TABELAS

-- TABELA CLIENTE
CREATE TABLE cliente (
  cliente_id INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(150) NOT NULL,
  tipo_pessoa ENUM('FISICA','JURIDICA') NOT NULL DEFAULT 'FISICA',
  cpf VARCHAR(20),
  rg VARCHAR(30),
  cnpj VARCHAR(30),
  inscr_estadual VARCHAR(50),
  telefone VARCHAR(30),
  email VARCHAR(100),
  logradouro VARCHAR(150),
  numero VARCHAR(20),
  complemento VARCHAR(100),
  bairro VARCHAR(80),
  cidade VARCHAR(80),
  estado VARCHAR(50),
  cep VARCHAR(20)
);

-- TABELA FUNCIONARIO
CREATE TABLE funcionario (
  func_id INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(150) NOT NULL,
  cargo ENUM('VENDEDOR','ALMOXARIFE','COMPRADOR','OUTRO') DEFAULT 'OUTRO',
  telefone VARCHAR(30),
  email VARCHAR(100)
);

-- TABELA PRODUTO
CREATE TABLE produto (
  prod_id INT AUTO_INCREMENT PRIMARY KEY,
  codigo VARCHAR(50) UNIQUE,
  descricao VARCHAR(200),
  modelo VARCHAR(100),
  marca VARCHAR(100),
  cor VARCHAR(50),
  preco_venda DECIMAL(10,2),
  qtd_minima INT DEFAULT 0
);

-- TABELA ESTOQUE
CREATE TABLE estoque (
  prod_id INT PRIMARY KEY,
  quantidade INT DEFAULT 0,
  FOREIGN KEY (prod_id) REFERENCES produto(prod_id)
);

-- TABELA PEDIDO DE VENDA
CREATE TABLE pedido_venda (
  ped_venda_id INT AUTO_INCREMENT PRIMARY KEY,
  cliente_id INT,
  vendedor_id INT,
  data_pedido DATETIME DEFAULT CURRENT_TIMESTAMP,
  tipo_pedido ENUM('LOJA','TELEFONE') DEFAULT 'LOJA',
  FOREIGN KEY (cliente_id) REFERENCES cliente(cliente_id),
  FOREIGN KEY (vendedor_id) REFERENCES funcionario(func_id)
);

-- TABELA ITEM DO PEDIDO DE VENDA
CREATE TABLE item_pedido_venda (
  item_id INT AUTO_INCREMENT PRIMARY KEY,
  ped_venda_id INT,
  prod_id INT,
  quantidade INT,
  preco_unitario DECIMAL(10,2),
  FOREIGN KEY (ped_venda_id) REFERENCES pedido_venda(ped_venda_id),
  FOREIGN KEY (prod_id) REFERENCES produto(prod_id)
);

-- TABELA PAGAMENTO
CREATE TABLE pagamento (
  pag_id INT AUTO_INCREMENT PRIMARY KEY,
  ped_venda_id INT,
  forma ENUM('DINHEIRO','CARTAO','CHEQUE') NOT NULL,
  valor DECIMAL(10,2),
  data_pagamento DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (ped_venda_id) REFERENCES pedido_venda(ped_venda_id)
);

-- 3️⃣ INSERIR CLIENTES
INSERT INTO cliente (nome, tipo_pessoa, cpf, rg, telefone, email, logradouro, numero, bairro, cidade, estado, cep)
VALUES
('Ana Silva','FISICA','123.456.789-00','MG-12.345.678','(31)99999-0001','ana@example.com','Rua A', '10','Centro','Belo Horizonte','MG','30100-000'),
('João Pereira','FISICA','234.567.890-11','SP-98.765.432','(11)98888-0002','joao@example.com','Av B', '200','Jardim','São Paulo','SP','01000-000'),
('Padaria Sabor Ltda','JURIDICA',NULL,NULL,'(11)4000-0003','contato@padaria.com','Av Central', '50','Vila','São Paulo','SP','01100-000'),
('Mariana Costa','FISICA','345.678.901-22','RJ-11.222.333','(21)97777-0004','mariana@example.com','Travessa C','5','Botafogo','Rio de Janeiro','RJ','22200-000'),
('Loja Esportiva SA','JURIDICA',NULL,NULL,'(41)3000-0005','vendas@lojaesportiva.com','Rua D','100','Centro','Curitiba','PR','80000-000');

-- 4️⃣ INSERIR FUNCIONÁRIOS
INSERT INTO funcionario (nome, cargo, telefone, email)
VALUES
('Carlos Souza','VENDEDOR','(31)91111-1111','carlos@empresa.com'),
('Fernanda Lima','COMPRADOR','(11)92222-2222','fernanda@empresa.com');

-- 5️⃣ INSERIR PRODUTOS
INSERT INTO produto (codigo, descricao, modelo, marca, cor, preco_venda, qtd_minima)
VALUES
('P001','Tênis Runner X','R-100','MarcaA','Preto',199.90,5),
('P002','Sandália Leve','S-200','MarcaB','Marrom',79.90,10),
('P003','Bota Highland','B-300','MarcaC','Marrom',249.90,3),
('P004','Sapato Social Classic','SS-400','MarcaD','Preto',179.90,4),
('P005','Tênis Corrida Pro','R-200','MarcaA','Branco',219.90,6);

-- 6️⃣ SIMULAR UMA VENDA
INSERT INTO pedido_venda (cliente_id, vendedor_id, tipo_pedido)
VALUES (1, 1, 'LOJA');

-- 7️⃣ ADICIONAR ITENS AO PEDIDO
INSERT INTO item_pedido_venda (ped_venda_id, prod_id, quantidade, preco_unitario)
VALUES
(1, 1, 2, 199.90),
(1, 2, 1, 79.90);

-- 8️⃣ REGISTRAR PAGAMENTO EM CARTÃO
INSERT INTO pagamento (ped_venda_id, forma, valor)
VALUES (1, 'CARTAO', 479.70);

-- 9️⃣ CONSULTAR CLIENTES QUE PAGARAM COM CARTÃO
SELECT DISTINCT c.nome, c.telefone, c.email
FROM cliente c
JOIN pedido_venda pv ON pv.cliente_id = c.cliente_id
JOIN pagamento p ON p.ped_venda_id = pv.ped_venda_id
WHERE p.forma = 'CARTAO';
