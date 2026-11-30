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
('Magnolia', 'Playboi Carti', 'Playboi Carti', 3*60 + 1, 'https://image-cdn-ak.spotifycdn.com/image/ab67616d00001e02e31a279d267f3b3d8912e6f1'),
('Sky', 'Playboi Carti', 'Whole Lotta Red', 3*60 + 13, 'https://image-cdn-ak.spotifycdn.com/image/ab67616d00001e0298ea0e689c91f8fea726d9bb'),
('Don''t Stop ''Til You Get Enough', 'Michael Jackson', 'Off the Wall', 6*60 + 5, 'https://image-cdn-ak.spotifycdn.com/image/ab67616d00001e022b74bf21c7e4f56758610949'),
('Rock with You', 'Michael Jackson', 'Off the Wall', 3*60 + 40, 'https://image-cdn-ak.spotifycdn.com/image/ab67616d00001e022b74bf21c7e4f56758610949'),
('Three Little Birds', 'Bob Marley & The Wailers', 'Exodus', 3*60 + 0, 'https://image-cdn-ak.spotifycdn.com/image/ab67616d00001e02d7f3e4d143c198d3542a775d'),
('Is This Love', 'Bob Marley & The Wailers', 'Legend', 3*60 + 52, 'https://image-cdn-ak.spotifycdn.com/image/ab67616d00001e02413a6c2c7b296d98171e5e21');

select * from usuario;
select * from musica;
select * from curtida;

-- selects das models
-- Consultas usadas em src/models, com valores de exemplo no lugar das variáveis
-- (usuário 1 e música 1). Os comandos que alteram dados estão comentados:
-- para testar um deles, tire o "--" e execute só aquele comando.

-- =============== usuarioModel.js ===============

-- cadastrar
-- INSERT INTO usuario (nome, email, senha) VALUES ('Teste', 'teste@exemplo.com', MD5('senha@123'));

-- autenticar (login)
SELECT id, nome, email FROM usuario WHERE email = 'teste@exemplo.com' AND senha = MD5('senha@123');

-- =============== musicaModel.js ===============

-- listar: todas as músicas; "curtiu" vem NULL quando o usuário não curtiu
select m.idMusica, m.titulo, m.artista, m.album, m.duracao, m.capa,
       c.fkUsuario as curtiu
from musica as m
left join curtida as c
    on c.fkMusica = m.idMusica and c.fkUsuario = '7'
order by m.idMusica;

-- =============== curtidasModel.js ===============

-- verificarSeCurtiu: devolve 0 (não curtiu) ou 1 (curtiu)
select count(*) as curtiu from curtida where fkUsuario = '1' and fkMusica = '1';

-- curtir
-- insert into curtida (fkUsuario, fkMusica) values (1, 1);

-- descurtir
-- delete from curtida where fkUsuario = '1' and fkMusica = '1';

select ifnull(sum(m.duracao), 0) as totalSegundos
from musica as m
join curtida as c 
	on c.fkMusica = m.idMusica 
join usuario as u
	on c.fkUsuario = u.id
where u.id = 7;

select count(*) as totalCurtidas
from curtida
where fkUsuario = 7;

select m.artista as artistaFavorito
from musica as m
join curtida as c
	on m.idMusica = c.fkMusica
where c.fkUsuario = 7
group by m.artista
order by sum(m.duracao) desc
limit 1;

