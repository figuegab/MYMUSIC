create database projeto_individual;
use projeto_individual;

create table usuario (
id int primary key auto_increment,
nome varchar(45),
email varchar(255),
senha varchar(255)
);
select * from usuario;