CREATE DATABASE IF NOT EXISTS escola;
USE escola;

CREATE TABLE IF NOT EXISTS aluno (
    id_aluno INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    nota DECIMAL(4,2) NOT NULL
);

DELIMITER //
CREATE PROCEDURE InserirAluno(
    IN p_nome VARCHAR(100),
    IN p_nota DECIMAL(4,2)
)
BEGIN
    INSERT INTO aluno (nome, nota) VALUES (p_nome, p_nota);
END //
DELIMITER ;

SELECT * FROM aluno;