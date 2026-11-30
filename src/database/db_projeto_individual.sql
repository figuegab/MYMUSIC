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
capa varchar(255) -- endereço (URL) da imagem da capa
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

-- ======================================================================
-- DADOS FICTÍCIOS: simulam outros usuários para a dashboard
-- Rodar uma vez só. Os ids começam em 101 para não bater com os
-- usuários criados pela tela de cadastro. Senha de todos: senha@123
-- Os ids das músicas (1 a 6) seguem a ordem do insert acima.
-- ======================================================================

insert into usuario (id, nome, email, senha) values
(2, 'Bruno Lima', 'bruno@exemplo.com', MD5('senha@123')),
(3, 'Carla Mendes', 'carla@exemplo.com', MD5('senha@123')),
(4, 'Diego Rocha', 'diego@exemplo.com', MD5('senha@123')),
(5, 'Elisa Martins', 'elisa@exemplo.com', MD5('senha@123')),
(6, 'Felipe Alves', 'felipe@exemplo.com', MD5('senha@123')),
(7, 'Gabriela Nunes', 'gabriela@exemplo.com', MD5('senha@123'));

insert into curtida (fkUsuario, fkMusica) values
(2, 2), (102, 3), (102, 6),
(3, 2), (103, 3), (103, 6),
(4, 1), (104, 2), (104, 3), (104, 5),
(5, 3), (105, 4), (105, 6),
(6, 1), (106, 2), (106, 3), (106, 6),
(7, 3);

select * from usuario;
select * from musica;
select * from curtida;

-- ======================================================================
-- CONSULTAS DAS MODELS (src/models)
-- Os valores de exemplo ocupam o lugar das variáveis do JavaScript
-- (usuário 101 e música 1). Os comandos que alteram dados estão
-- comentados: para testar um deles, tire o "--" e execute só aquele.
-- ======================================================================

-- =============== usuarioModel.js ===============

-- cadastrar
-- insert into usuario (nome, email, senha) values ('Teste', 'teste@exemplo.com', MD5('senha@123'));

-- autenticar (login)
select id, nome, email from usuario where email = 'ana@exemplo.com' and senha = MD5('senha@123');

-- =============== musicaModel.js ===============

-- listar: todas as músicas; "curtiu" vem NULL quando o usuário não curtiu
select m.idMusica, m.titulo, m.artista, m.album, m.duracao, m.capa,
       c.fkUsuario as curtiu
from musica as m
left join curtida as c
    on c.fkMusica = m.idMusica and c.fkUsuario = '1'
order by m.idMusica;

-- =============== curtidasModel.js ===============

-- verificarSeCurtiu: devolve 0 (não curtiu) ou 1 (curtiu)
select count(*) as curtiu from curtida where fkUsuario = '1' and fkMusica = '1';

-- curtir
-- insert into curtida (fkUsuario, fkMusica) values (101, 6);

-- descurtir
-- delete from curtida where fkUsuario = '101' and fkMusica = '6';

-- =============== dashboardModel.js ===============

-- buscarTotalMinutos: soma em segundos (o JavaScript converte para minutos)
select ifnull(sum(m.duracao), 0) as totalSegundos
from musica as m
join curtida as c
    on c.fkMusica = m.idMusica
join usuario as u
    on c.fkUsuario = u.id
where u.id = '1';

-- buscarTotalCurtidas
select count(*) as totalCurtidas
from curtida
where fkUsuario = '1';

-- buscarArtistaFavorito: artista com mais tempo nas curtidas do usuário
select m.artista as artistaFavorito
from musica as m
join curtida as c
    on m.idMusica = c.fkMusica
where c.fkUsuario = '1'
group by m.artista
order by sum(m.duracao) desc
limit 1;

-- buscarGraficoMusicasMaisCurtidas (todos os usuários)
select count(c.fkUsuario) as qtdCurtidas, m.artista as artista, m.titulo as titulo
from musica as m
left join curtida as c
    on m.idMusica = c.fkMusica
group by m.idMusica, m.titulo, m.artista
order by qtdCurtidas desc;

-- buscarGraficoArtistaMaisCurtidos (todos os usuários)
select count(c.fkUsuario) as qtdCurtidas, m.artista as artista
from musica as m
left join curtida as c
    on m.idMusica = c.fkMusica
group by m.artista
order by artista;
