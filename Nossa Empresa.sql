CREATE DATABASE IF NOT EXISTS PulseClub;
USE PulseClub;

CREATE TABLE eventos (
    id_evento INT AUTO_INCREMENT PRIMARY KEY,
    nome_evento VARCHAR(100) NOT NULL,
    data_evento DATE NOT NULL,
    capacidade_maxima INT NOT NULL,
    CONSTRAINT uq_evento_data UNIQUE (nome_evento, data_evento)
);

CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf CHAR(11) NOT NULL UNIQUE,
    data_nascimento DATE NOT NULL
);

CREATE TABLE produtos_bar (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    preco DECIMAL(10, 2) NOT NULL,
    quantidade_estoque INT NOT NULL
);

CREATE TABLE reservas_comandas (
    id_registro INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_evento INT NOT NULL,
    id_produto INT NOT NULL,
    tipo_camarote_ou_mesa VARCHAR(40) NOT NULL,
    quantidade INT NOT NULL,
    valor_total DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_reserva_cliente FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
    CONSTRAINT fk_reserva_evento FOREIGN KEY (id_evento) REFERENCES eventos(id_evento),
    CONSTRAINT fk_reserva_produto FOREIGN KEY (id_produto) REFERENCES produtos_bar(id_produto)
);

INSERT INTO eventos (nome_evento, data_evento, capacidade_maxima)
VALUES ('Neon Friday', '2026-12-04', 450);

INSERT INTO clientes (nome, cpf, data_nascimento)
VALUES ('Lucas Almeida', '12345678901', '2000-05-14');

INSERT INTO produtos_bar (nome, categoria, preco, quantidade_estoque)
VALUES ('Combo Gin Tropical', 'Combo', 180.00, 35);

INSERT INTO reservas_comandas (
    id_cliente, id_evento, id_produto,
    tipo_camarote_ou_mesa, quantidade, valor_total
)
VALUES (1, 1, 1, 'Camarote VIP 02', 1, 180.00);

-- Exemplo de senha forte com símbolo (ajuste conforme orientação do professor/grupo)
CREATE USER IF NOT EXISTS 'y6C6XDnU9nPaFMZ.gerente'@'%' IDENTIFIED BY 'DJ0SoDCUwyvqesu4!';
GRANT ALL PRIVILEGES ON PulseClub.* TO 'y6C6XDnU9nPaFMZ.gerente'@'%';

CREATE USER IF NOT EXISTS 'y6C6XDnU9nPaFMZ.portaria'@'%' IDENTIFIED BY 'DJ0SoDCUwyvqesu4!';
GRANT SELECT ON PulseClub.eventos TO 'y6C6XDnU9nPaFMZ.portaria'@'%';
GRANT SELECT, INSERT, UPDATE ON PulseClub.clientes TO 'y6C6XDnU9nPaFMZ.portaria'@'%';
GRANT SELECT, INSERT, UPDATE ON PulseClub.reservas_comandas TO 'y6C6XDnU9nPaFMZ.portaria'@'%';

CREATE USER IF NOT EXISTS 'y6C6XDnU9nPaFMZ.bar'@'%' IDENTIFIED BY 'DJ0SoDCUwyvqesu4!';
GRANT SELECT, INSERT, UPDATE ON PulseClub.produtos_bar TO 'y6C6XDnU9nPaFMZ.bar'@'%';
GRANT SELECT, INSERT, UPDATE ON PulseClub.reservas_comandas TO 'y6C6XDnU9nPaFMZ.bar'@'%';

CREATE USER IF NOT EXISTS 'y6C6XDnU9nPaFMZ.auditoria'@'%' IDENTIFIED BY 'DJ0SoDCUwyvqesu4!';
GRANT SELECT ON PulseClub.eventos TO 'y6C6XDnU9nPaFMZ.auditoria'@'%';
GRANT SELECT ON PulseClub.clientes TO 'y6C6XDnU9nPaFMZ.auditoria'@'%';
GRANT SELECT ON PulseClub.produtos_bar TO 'y6C6XDnU9nPaFMZ.auditoria'@'%';
GRANT SELECT ON PulseClub.reservas_comandas TO 'y6C6XDnU9nPaFMZ.auditoria'@'%';

SHOW GRANTS FOR 'y6C6XDnU9nPaFMZ.gerente'@'%';
SHOW GRANTS FOR 'y6C6XDnU9nPaFMZ.portaria'@'%';
SHOW GRANTS FOR 'y6C6XDnU9nPaFMZ.bar'@'%';
SHOW GRANTS FOR 'y6C6XDnU9nPaFMZ.auditoria'@'%';

USE  PulseCLub;

SELECT SUM(valor_total) AS total_vendas FROM reservas_comandas;
UPDATE produtos_bar SET preco = 190.00 WHERE id_produto = 1;

INSERT INTO clientes (nome, cpf, data_nascimento)
VALUES ('Camila Rocha', '45678901234', '1999-11-08');

-- Comando que deve falhar
UPDATE produtos_bar SET preco = 220.00 WHERE id_produto = 1;

USE PulseClub;

-- Remove o privilégio UPDATE em produtos_bar da conta portaria
REVOKE UPDATE ON PulseClub.produtos_bar FROM 'y6C6XDnU9nPaFMZ.portaria'@'%';
SHOW GRANTS FOR 'y6C6XDnU9nPaFMZ.portaria'@'%';

-- Confere as permissões atuais da portaria
SHOW GRANTS FOR 'y6C6XDnU9nPaFMZ.portaria'@'%';

UPDATE produtos_bar SET preco = 220.00 WHERE id_produto = 1;