DROP DATABASE IF EXISTS saep_db;
CREATE DATABASE saep_db;
USE saep_db;


CREATE TABLE usuario (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    senha VARCHAR(255) NOT NULL,
    tipo_usuario VARCHAR(50) NOT NULL

);


INSERT INTO usuario
(nome, email, senha, tipo_usuario)

VALUES
(
    'Maria Silva',
    'maria@fashion.com',
    '123456',
    'Administrador'
),

(
    'João Souza',
    'joao@fashion.com',
    '123456',
    'Estoquista'
),

(
    'Ana Costa',
    'ana@fashion.com',
    '123456',
    'Gerente'
);


CREATE TABLE produto (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome_produto VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    quantidade_estoque INT NOT NULL DEFAULT 0,
    tamanho VARCHAR(20),
    estoque_minimo INT NOT NULL DEFAULT 5,
    descricao TEXT,
    cor VARCHAR(30)
);


INSERT INTO produto
(
    nome_produto,
    categoria,
    preco,
    quantidade_estoque,
    tamanho,
    estoque_minimo,
    descricao,
    cor
)

VALUES
(
    'Camiseta Oversized',
    'Camiseta',
    79.90,
    20,
    'M',
    5,
    'Camiseta casual de modelagem ampla',
    'Preta'
),

(
    'Vestido Floral',
    'Vestido',
    129.90,
    15,
    'G',
    3,
    'Vestido estampado com flores',
    'Rosa'
),

(
    'Calça Jeans Skinny',
    'Calça',
    99.90,
    5,
    '42',
    2,
    'Calça jeans ajustada ao corpo',
    'Azul Escuro'
);


CREATE TABLE movimentacao (

    id_movimentacao INT AUTO_INCREMENT PRIMARY KEY,

    id_produto INT NOT NULL,

    id_usuario INT NOT NULL,

    quantidade INT NOT NULL,

    data_movimentacao DATE NOT NULL,

    observacao VARCHAR(255),

    tipo_movimentacao VARCHAR(20) NOT NULL,

    CONSTRAINT fk_movimentacao_produto
    FOREIGN KEY (id_produto)
    REFERENCES produto(id_produto),

    CONSTRAINT fk_movimentacao_usuario
    FOREIGN KEY (id_usuario)
    REFERENCES usuario(id_usuario)

);


INSERT INTO movimentacao
(
    id_produto,
    id_usuario,
    quantidade,
    data_movimentacao,
    observacao,
    tipo_movimentacao
)

VALUES
(
    1,
    1,
    10,
    '2025-09-01',
    'Entrada de mercadoria',
    'Entrada'
),

(
    2,
    2,
    3,
    '2025-09-05',
    'Venda para cliente',
    'Saida'
),

(
    3,
    3,
    2,
    '2025-09-10',
    'Ajuste de estoque',
    'Saida'
);

SELECT * FROM usuario;

SELECT * FROM produto;

SELECT * FROM movimentacao;