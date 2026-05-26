-- =========================================
-- CRIAÇÃO DA TABELA CURSOS
-- =========================================

CREATE TABLE Cursos (
    id INT PRIMARY KEY,
    nome VARCHAR(250)
);

-- =========================================
-- CRIAÇÃO DA TABELA ALUNOS
-- =========================================

CREATE TABLE Alunos (
    id INT PRIMARY KEY,
    nome VARCHAR(250),
    curso INT,
    salario DOUBLE,
    idade INT,
    FOREIGN KEY (curso) REFERENCES Cursos(id)
);

-- =========================================
-- INSERINDO DADOS NA TABELA CURSOS
-- =========================================

INSERT INTO Cursos (id, nome)
VALUES (1, 'Informática');

INSERT INTO Cursos (id, nome)
VALUES (2, 'Administração');

-- =========================================
-- INSERINDO DADOS NA TABELA ALUNOS
-- =========================================

INSERT INTO Alunos (id, nome, curso, salario, idade)
VALUES (1, 'Carlos', 1, 1500.00, 20);

INSERT INTO Alunos (id, nome, curso, salario, idade)
VALUES (2, 'Ana', 2, 1800.00, 22);

-- =========================================
-- EXEMPLO DE SELECT
-- =========================================

SELECT * FROM Alunos;

SELECT nome, idade FROM Alunos;

-- =========================================
-- EXEMPLO DE INNER JOIN
-- =========================================

SELECT 
    Alunos.nome AS Aluno,
    Cursos.nome AS Curso
FROM Alunos
INNER JOIN Cursos
ON Alunos.curso = Cursos.id;

-- =========================================
-- EXEMPLO DE DELETE
-- =========================================

DELETE FROM Alunos
WHERE id = 1;

-- =========================================
-- EXEMPLO DE DROP
-- =========================================

DROP TABLE Alunos;