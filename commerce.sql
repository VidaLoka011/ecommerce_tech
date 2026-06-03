CREATE DATABASE commerce;
use commerce;

CREATE TABLE Vendas (
    id_venda INTEGER PRIMARY KEY AUTOINCREMENT,
    id_cliente INTEGER,
    id_produto INTEGER,
    data_venda DATE,
    
    FOREIGN KEY (id_cliente)
        REFERENCES Clientes(id_cliente),

    FOREIGN KEY (id_produto)
        REFERENCES Produtos(id_produto)
);

INSERT INTO Clientes
(nome, email, data_ultima_compra, status)
VALUES
('Joao Silva', 'joao@email.com', '2026-01-15', 'Ativo'),
('Maria Souza', 'maria@email.com', '2026-02-20', 'Ativo'),
('Carlos Lima', 'carlos@email.com', '2026-03-10', 'Inativo');

INSERT INTO Vendas
(id_cliente, id_produto, data_venda)
VALUES
(1,1,'2026-04-01'),
(2,2,'2026-04-05'),
(3,3,'2026-04-10');

CREATE TABLE Vendas_auditoria (
    id_auditoria INTEGER PRIMARY KEY AUTOINCREMENT,
    id_venda INTEGER,
    id_cliente INTEGER,

    FOREIGN KEY (id_venda)
        REFERENCES Vendas(id_venda),

    FOREIGN KEY (id_cliente)
        REFERENCES Clientes(id_cliente)
);

CREATE TABLE Vendas_auditoria_2026 (
    id_auditoria INTEGER PRIMARY KEY AUTOINCREMENT,
    id_venda INTEGER,
    id_cliente INTEGER,

    FOREIGN KEY (id_venda)
        REFERENCES Vendas(id_venda),

    FOREIGN KEY (id_cliente)
        REFERENCES Clientes(id_cliente)
);

INSERT INTO Vendas_auditoria_2026
(id_venda, id_cliente)

SELECT
    v.id_venda,
    v.id_cliente
FROM Vendas v
WHERE strftime('%Y', v.data_venda) = '2026';