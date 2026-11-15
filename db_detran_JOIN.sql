create database bd_detran;
use bd_detran;

create table tb_proprietario (
cd_cpf varchar (11) not null primary key,
nm_proprietario varchar (60) not null,
ds_profissao varchar (60) not null);

create table tb_carro (
cd_placa varchar(7) not null primary key,
nm_marca varchar (45),
nm_modelo varchar (45),
vl_fipe double,
ds_cor varchar (45),
ds_categoria varchar (45) not null,
fk_cd_cpf varchar(11),
foreign key (fk_cd_cpf) references tb_proprietario(cd_cpf));

insert into tb_proprietario (cd_cpf, nm_proprietario,ds_profissao) values

('11111111111', 'João Silva', 'Professor'),
('22221111111', 'Maria Silva', 'Contador'),
('22233331111', 'Lucas Ferreira', 'Advogado'),
('11193221111', 'José Ferreira', 'Médico'),
('32451111111', 'Julio Gomes', 'Empresário'),
('55554431111', 'Gabriela Silva', 'Vendedor'),
('11422922111', 'Nicholas Ferreira', 'Professor'),
('11121324111', 'João Silva', 'Admnistrador');

insert into tb_carro (cd_placa, nm_marca, nm_modelo, vl_fipe, ds_cor,
 ds_categoria, fk_cd_cpf) values
 ('ABC1234', 'Toyota', 'Corolla', 85000.00, 'Prata', 'Sedan', '11111111111'),
('DEF5678', 'Honda', 'Civic', 92000.00, 'Preto', 'Sedan', '22221111111'),
('GHI9012', 'Ford', 'Ka', 45000.00, 'Branco', 'Hatch', '22233331111'),
('JKL3456', 'Chevrolet', 'Onix', 60000.00, 'Vermelho', 'Hatch', '11193221111'),
('MNO7890', 'Volkswagen', 'Gol', 40000.00, 'Cinza', 'Hatch', '32451111111'),
('PQR2345', 'Hyundai', 'HB20', 55000.00, 'Azul', 'Hatch', '55554431111'),
('STU6789', 'Jeep', 'Renegade', 110000.00, 'Branco', 'SUV', '11422922111'),
('VWX1122', 'Fiat', 'Argo', 50000.00, 'Preto', 'Hatch', '11121324111');

select cd_cpf as 'CPF', nm_proprietario as 'NOME' from tb_proprietario
where nm_proprietario like '%Silva';

Select prop.nm_proprietario as 'NOME', carro.cd_placa as 'PLACA', carro.nm_marca as 'MARCA',
carro.nm_modelo as 'MODELO'
From tb_proprietario prop
Inner Join tb_carro carro on prop.cd_cpf = carro.fk_cd_cpf
where prop.nm_proprietario like '%Silva';

Select prop.nm_proprietario as 'NOME', avg (tb_carro.vl_fipe) as 'MÉDIA DE VALORES'
From tb_proprietario prop
Inner Join tb_carro on prop.cd_cpf = tb_carro.fk_cd_cpf where prop.nm_proprietario like '%Silva'
Group by prop.nm_proprietario;

/*
1- ESCREVA UMA QUERY QUE RETORNE O NOME DO PROPRIETARIO E A SOMA TOTAL DO VALOR DE SEUS VEÍCULOS
2- ESCREVA UMA QUERY QUE RETORNE O NOME DO PROPRIETARIO, NOME DA MARCA E O MODELO DOS VEÍCULOS PORÉM APENAS DE VEÍCULOS COM VALOR DE TABELA FIPE MAIOR QUE 50000.00
3- ESCREVA UMA QUERY QUE RETORNE O NOME DO PROPRIETARIO, NOME DA MARCA E O MODELO DOS VEÍCULOS PORÉM APENAS DE VEÍCULOS COM VALOR DE TABELA FIPE MENOR QUE 100000.00
4- ESCREVA UMA QUERY QUE RETORNE O NOME DO PROPRIETARIO E O VALOR DO VEICULO MAIS BARATO QUE ELE POSSUI;
5- ESCREVA UMA QUERY QUE RETORNE O NOME DO PROPRIETARIO E O VALOR DO VEICULO MAIS CARO QUE ELE POSSUI;
*/

/* 1*/
Select prop.nm_proprietario as 'NOME', SUM(tb_carro.vl_fipe) as 'SOMA DE VALORES'
From tb_proprietario prop
Inner Join tb_carro on prop.cd_cpf = tb_carro.fk_cd_cpf
Group by prop.nm_proprietario;

/* 2*/
SELECT 
    p.nm_proprietario AS 'PROPRIETARIO',
    c.nm_marca AS 'MARCA',
    c.nm_modelo AS 'MODELO'
FROM tb_proprietario p
INNER JOIN tb_carro c 
    ON p.cd_cpf = c.fk_cd_cpf
WHERE c.vl_fipe > 50000.00;

/* 3*/
SELECT 
    p.nm_proprietario AS 'PROPRIETARIO',
    c.nm_marca AS 'MARCA',
    c.nm_modelo AS 'MODELO'
FROM tb_proprietario p
INNER JOIN tb_carro c 
    ON p.cd_cpf = c.fk_cd_cpf
WHERE c.vl_fipe < 100000.00;

/* 4*/
SELECT 
    p.nm_proprietario AS 'PROPRIETARIO',
    MIN(c.vl_fipe) AS 'MENOR_VALOR'
FROM tb_proprietario p
INNER JOIN tb_carro c 
    ON p.cd_cpf = c.fk_cd_cpf
GROUP BY p.nm_proprietario;

/* 5*/
SELECT 
    p.nm_proprietario AS 'PROPRIETARIO',
    MAX(c.vl_fipe) AS 'MAIOR_VALOR'
FROM tb_proprietario p
INNER JOIN tb_carro c 
    ON p.cd_cpf = c.fk_cd_cpf
GROUP BY p.nm_proprietario;

SELECT 
    cd_placa AS 'PLACA',
    nm_marca AS 'MARCA',
    nm_modelo AS 'MODELO',
    vl_fipe AS 'VALOR FIPE'
FROM tb_carro
WHERE vl_fipe BETWEEN 50000.00 AND 100000.00;

SELECT 
    cd_placa AS 'PLACA',
    nm_marca AS 'MARCA',
    nm_modelo AS 'MODELO',
    ds_cor AS 'COR'
FROM tb_carro
WHERE ds_cor IN ('Branco', 'Preto', 'Prata');

UPDATE tb_carro
SET ds_cor = NULL
WHERE cd_placa = 'GHI9012';

SELECT 
    cd_placa AS 'PLACA',
    nm_marca AS 'MARCA',
    nm_modelo AS 'MODELO',
    ds_cor AS 'COR'
FROM tb_carro
WHERE ds_cor IS NULL;

/* EXEMPLO DE ORDER BY */
SELECT 
    cd_placa AS 'PLACA',
    nm_marca AS 'MARCA',
    nm_modelo AS 'MODELO',
    vl_fipe AS 'VALOR FIPE'
FROM tb_carro
ORDER BY vl_fipe DESC;


SELECT 
    p.nm_proprietario AS 'PROPRIETARIO',
    c.nm_marca AS 'MARCA',
    c.nm_modelo AS 'MODELO'
FROM tb_proprietario p
LEFT JOIN tb_carro c 
    ON p.cd_cpf = c.fk_cd_cpf;

SELECT 
    p.nm_proprietario AS 'PROPRIETARIO',
    c.nm_marca AS 'MARCA',
    c.nm_modelo AS 'MODELO'
FROM tb_proprietario p
RIGHT JOIN tb_carro c 
    ON p.cd_cpf = c.fk_cd_cpf;

SELECT 
    p.nm_proprietario AS 'PROPRIETARIO',
    c.nm_marca AS 'MARCA',
    c.nm_modelo AS 'MODELO'
FROM tb_proprietario p
LEFT JOIN tb_carro c ON p.cd_cpf = c.fk_cd_cpf

UNION

SELECT 
    p.nm_proprietario AS 'PROPRIETARIO',
    c.nm_marca AS 'MARCA',
    c.nm_modelo AS 'MODELO'
FROM tb_proprietario p
RIGHT JOIN tb_carro c ON p.cd_cpf = c.fk_cd_cpf;