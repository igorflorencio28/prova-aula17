CREATE DATABASE Loja;
USE Loja;


CREATE TABLE Produtos(
    ProdutoID INT PRIMARY KEY AUTO_INCREMENT,
    NomeProduto VARCHAR(200),
    Quantidade INT,
    Preco FLOAT
);

INSERT INTO Produtos(NomeProduto, Quantidade, Preco) VALUES
('Placa mãe', 20, 750.00),
('Placa de vídeo', 15, 5700.00),
('Memória RAM', 5, 875.00);

SELECT * FROM Produtos;


CREATE TABLE Fornecedores(
    FornecedorID INT PRIMARY KEY AUTO_INCREMENT,
    NomeFornecedor VARCHAR(200),
    CNPJ VARCHAR(18),
    Telefone VARCHAR(15)
);

INSERT INTO Fornecedores(NomeFornecedor, CNPJ, Telefone) VALUES
('Tech Supply Ltda', '12.345.678/0001-90', '(11) 98765-4321'),
('Hardware Brasil', '98.765.432/0001-10', '(21) 91234-5678');

Select * FROM Fornecedores;


CREATE TABLE Estoque(
    EstoqueID INT PRIMARY KEY AUTO_INCREMENT, 
    ProdutoID INT NOT NULL,
    FornecedorID INT NOT NULL,
    Quantidade INT NOT NULL,
    DataEntrada DATE NOT NULL,
    
    CONSTRAINT fk_estoque_produto 
        FOREIGN KEY (ProdutoID) 
        REFERENCES Produtos(ProdutoID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    
    CONSTRAINT fk_estoque_fornecedor 
        FOREIGN KEY (FornecedorID) 
        REFERENCES Fornecedores(FornecedorID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

Select * FROM Estoque;


INSERT INTO Estoque(ProdutoID, FornecedorID, Quantidade, DataEntrada) VALUES
(1, 1, 50, '2024-11-15'),
(2, 2, 30, '2024-11-20'),
(3, 1, 100, '2024-12-01');

SELECT CONSTRAINT_NAME, TABLE_NAME,COLUMN_NAME, REFERENCED_TABLE_NAME, REFERENCED_COLUMN_NAME FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE WHERE TABLE_NAME = 'Estoque'  AND TABLE_SCHEMA = 'Loja' AND REFERENCED_TABLE_NAME IS NOT NULL;

