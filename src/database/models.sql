-- ======================================================================
-- CONSULTAS DAS MODELS (src/models)
-- Os valores de exemplo ocupam o lugar das variáveis do JavaScript
-- (usuário 1 e música 1). Os comandos que alteram dados estão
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

-- cadastrar: a duração é gravada em segundos (3:45 = 225)
-- insert into musica (titulo, artista, album, duracao, capa)
-- values ('Teste', 'Artista Teste', 'Album Teste', '225', 'https://exemplo.com/capa.jpg');

-- =============== curtidasModel.js ===============

-- verificarSeCurtiu: devolve 0 (não curtiu) ou 1 (curtiu)
select count(*) as curtiu from curtida where fkUsuario = '1' and fkMusica = '1';

-- curtir
-- insert into curtida (fkUsuario, fkMusica) values (1, 6);

-- descurtir
-- delete from curtida where fkUsuario = '1' and fkMusica = '6';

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
order by qtdCurtidas desc, m.titulo
limit 12;

-- buscarGraficoArtistaMaisCurtidos (todos os usuários)
select count(c.fkUsuario) as qtdCurtidas, m.artista as artista
from musica as m
left join curtida as c
    on m.idMusica = c.fkMusica
group by m.artista
order by qtdCurtidas desc, artista
limit 6;