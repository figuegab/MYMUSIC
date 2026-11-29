create database projeto_individual;
use projeto_individual;

create table usuario (
id int primary key auto_increment,
nome varchar(45),
email varchar(255),
senha varchar(255)
);

create table musica (
idMusica int primary key auto_increment,
titulo varchar(255),
artista varchar(255),
album varchar(255),
duracao int, -- duração em SEGUNDOS (ex.: 3:45 = 3*60 + 45 = 225)
capa varchar(255) -- caminho da imagem dentro de public/
);

create table curtida (
fkUsuario int,
fkMusica int,
dtCurtida datetime default current_timestamp,
primary key (fkUsuario, fkMusica),
foreign key (fkUsuario) references usuario(id),
foreign key (fkMusica) references musica(idMusica)
);

insert into musica (titulo, artista, album, duracao, capa) values
('Magnolia', 'Playboi Carti', 'Playboi Carti', 3*60 + 1, 'assets/imgs/home/carti.jpg'),
('Sky', 'Playboi Carti', 'Whole Lotta Red', 3*60 + 13, 'assets/imgs/home/carti.jpg'),
('Don''t Stop ''Til You Get Enough', 'Michael Jackson', 'Off the Wall', 6*60 + 5, 'assets/imgs/home/michael.jpg'),
('Rock with You', 'Michael Jackson', 'Off the Wall', 3*60 + 40, 'assets/imgs/home/michael.jpg'),
('Three Little Birds', 'Bob Marley & The Wailers', 'Legend', 3*60 + 0, 'assets/imgs/home/bob.jpg'),
('Is This Love', 'Bob Marley & The Wailers', 'Legend', 3*60 + 52, 'assets/imgs/home/bob.jpg');

select * from usuario;
select * from musica;
select * from curtida;