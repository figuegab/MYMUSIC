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

insert into usuario (nome, email, senha) values ('Gabriel', 'email@email.com', MD5('senha@123'));

-- Playboi Carti
insert into musica (titulo, artista, album, duracao, capa) values
('Magnolia', 'Playboi Carti', 'Playboi Carti', 3*60 + 1, 'https://image-cdn-ak.spotifycdn.com/image/ab67616d00001e02e31a279d267f3b3d8912e6f1'),
('Sky', 'Playboi Carti', 'Whole Lotta Red', 3*60 + 13, 'https://image-cdn-ak.spotifycdn.com/image/ab67616d00001e0298ea0e689c91f8fea726d9bb'),
('Foreign', 'Playboi Carti', 'Die Lit', 2*60 + 23, 'https://is1-ssl.mzstatic.com/image/thumb/Music122/v4/a2/38/52/a23852d9-21e4-5ac5-6d75-2682fecdda46/18UMGIM26096.rgb.jpg/300x300bb.jpg'),
('Location', 'Playboi Carti', 'Playboi Carti', 2*60 + 49, 'https://is1-ssl.mzstatic.com/image/thumb/Music122/v4/f9/58/95/f95895f4-0ef6-a636-241e-ba4824ef6621/17UMGIM08349.rgb.jpg/300x300bb.jpg'),
('Shoota', 'Playboi Carti', 'Die Lit', 2*60 + 34, 'https://is1-ssl.mzstatic.com/image/thumb/Music122/v4/a2/38/52/a23852d9-21e4-5ac5-6d75-2682fecdda46/18UMGIM26096.rgb.jpg/300x300bb.jpg'),
('Place', 'Playboi Carti', 'Whole Lotta Red', 1*60 + 57, 'https://is1-ssl.mzstatic.com/image/thumb/Music115/v4/ba/1e/05/ba1e058e-5637-e53c-563c-f5b9a1a6c344/20UM1IM18331.rgb.jpg/300x300bb.jpg'),
('R.I.P.', 'Playboi Carti', 'Die Lit', 3*60 + 12, 'https://is1-ssl.mzstatic.com/image/thumb/Music122/v4/a2/38/52/a23852d9-21e4-5ac5-6d75-2682fecdda46/18UMGIM26096.rgb.jpg/300x300bb.jpg'),
('Long Time (Intro)', 'Playboi Carti', 'Die Lit', 3*60 + 32, 'https://is1-ssl.mzstatic.com/image/thumb/Music122/v4/a2/38/52/a23852d9-21e4-5ac5-6d75-2682fecdda46/18UMGIM26096.rgb.jpg/300x300bb.jpg'),
('ILoveUIHateU', 'Playboi Carti', 'Whole Lotta Red', 2*60 + 15, 'https://is1-ssl.mzstatic.com/image/thumb/Music115/v4/ba/1e/05/ba1e058e-5637-e53c-563c-f5b9a1a6c344/20UM1IM18331.rgb.jpg/300x300bb.jpg'),
('RATHER LIE', 'Playboi Carti', 'MUSIC', 3*60 + 30, 'https://is1-ssl.mzstatic.com/image/thumb/Music211/v4/03/24/10/03241047-f22d-7e64-3932-6df7550acc42/25UMGIM46212.rgb.jpg/300x300bb.jpg'),
('EVIL J0RDAN', 'Playboi Carti', 'MUSIC', 3*60 + 4, 'https://is1-ssl.mzstatic.com/image/thumb/Music211/v4/03/24/10/03241047-f22d-7e64-3932-6df7550acc42/25UMGIM46212.rgb.jpg/300x300bb.jpg'),
('TOXIC', 'Playboi Carti', 'MUSIC', 2*60 + 15, 'https://is1-ssl.mzstatic.com/image/thumb/Music211/v4/03/24/10/03241047-f22d-7e64-3932-6df7550acc42/25UMGIM46212.rgb.jpg/300x300bb.jpg'),
('FOMDJ', 'Playboi Carti', 'MUSIC - Sorry 4 da Wait', 3*60 + 20, 'https://is1-ssl.mzstatic.com/image/thumb/Music221/v4/fe/fc/f3/fefcf31a-4a86-9cc7-8e8e-9b777e6c6a40/25UMGIM46212.rgb.jpg/300x300bb.jpg');

-- Michael Jackson
insert into musica (titulo, artista, album, duracao, capa) values
('Billie Jean', 'Michael Jackson', 'Thriller', 4*60 + 54, 'https://is1-ssl.mzstatic.com/image/thumb/Music124/v4/af/03/0c/af030ca9-b771-5e45-85f8-a501d689c552/MichaelJackson_Thriller_G0100017010721_F_001_1400x1400RGB.jpeg/300x300bb.jpg'),
('Don''t Stop ''Til You Get Enough', 'Michael Jackson', 'Off the Wall', 6*60 + 5, 'https://image-cdn-ak.spotifycdn.com/image/ab67616d00001e022b74bf21c7e4f56758610949'),
('Black or White', 'Michael Jackson', 'Dangerous', 4*60 + 16, 'https://is1-ssl.mzstatic.com/image/thumb/Music125/v4/cf/68/f9/cf68f9d4-e395-9ced-3e50-8cf7f1f9d3e0/884977307832.jpg/300x300bb.jpg'),
('Remember the Time', 'Michael Jackson', 'Dangerous', 4*60 + 0, 'https://is1-ssl.mzstatic.com/image/thumb/Music125/v4/cf/68/f9/cf68f9d4-e395-9ced-3e50-8cf7f1f9d3e0/884977307832.jpg/300x300bb.jpg'),
('Off the Wall', 'Michael Jackson', 'Off the Wall', 4*60 + 6, 'https://is1-ssl.mzstatic.com/image/thumb/Music221/v4/0c/fe/a3/0cfea324-57c1-d530-5248-9bb591bbd7bf/074643574525.jpg/300x300bb.jpg'),
('Rock with You', 'Michael Jackson', 'Off the Wall', 3*60 + 40, 'https://image-cdn-ak.spotifycdn.com/image/ab67616d00001e022b74bf21c7e4f56758610949'),
('Leave Me Alone', 'Michael Jackson', 'Bad', 4*60 + 40, 'https://is1-ssl.mzstatic.com/image/thumb/Music124/v4/f7/be/db/f7bedbe7-8ef8-36ae-f227-d407e1cf0ec6/MichaelJackson_BadRemastered_G010002832827D_F_001_RGB.jpeg/300x300bb.jpg');

-- The Jacksons
insert into musica (titulo, artista, album, duracao, capa) values
('Blame It on the Boogie', 'The Jacksons', 'Destiny', 3*60 + 35, 'https://is1-ssl.mzstatic.com/image/thumb/Music125/v4/be/35/87/be3587f0-e704-81b3-60dd-711a64391d18/dj.gznkttiy.jpg/300x300bb.jpg');

-- Bob Marley & The Wailers
insert into musica (titulo, artista, album, duracao, capa) values
('Is This Love', 'Bob Marley & The Wailers', 'Legend', 3*60 + 52, 'https://image-cdn-ak.spotifycdn.com/image/ab67616d00001e02413a6c2c7b296d98171e5e21'),
('Three Little Birds', 'Bob Marley & The Wailers', 'Exodus', 3*60 + 0, 'https://image-cdn-ak.spotifycdn.com/image/ab67616d00001e02d7f3e4d143c198d3542a775d'),
('Jamming', 'Bob Marley & The Wailers', 'Exodus', 3*60 + 31, 'https://is1-ssl.mzstatic.com/image/thumb/Music116/v4/23/fa/f8/23faf820-c4fa-2bf1-d672-846971f5cf5c/06UMGIM31355.rgb.jpg/300x300bb.jpg'),
('I Shot the Sheriff', 'Bob Marley & The Wailers', 'Burnin''', 4*60 + 40, 'https://is1-ssl.mzstatic.com/image/thumb/Music123/v4/77/7b/c4/777bc45a-39da-e818-6f9d-8dcbfe0b0555/06UMGIM20349.rgb.jpg/300x300bb.jpg'),
('Waiting in Vain', 'Bob Marley & The Wailers', 'Exodus', 4*60 + 15, 'https://is1-ssl.mzstatic.com/image/thumb/Music112/v4/49/21/30/4921309f-161b-d401-0488-2dc039bcc4b5/22UMGIM46736.rgb.jpg/300x300bb.jpg'),
('Exodus', 'Bob Marley & The Wailers', 'Exodus', 7*60 + 40, 'https://is1-ssl.mzstatic.com/image/thumb/Music112/v4/49/21/30/4921309f-161b-d401-0488-2dc039bcc4b5/22UMGIM46736.rgb.jpg/300x300bb.jpg');

-- Kanye West
insert into musica (titulo, artista, album, duracao, capa) values
('Flashing Lights', 'Kanye West', 'Graduation', 3*60 + 57, 'https://is1-ssl.mzstatic.com/image/thumb/Music128/v4/39/25/2d/39252d65-2d50-b991-0962-f7a98a761271/00602517483507.rgb.jpg/300x300bb.jpg'),
('Saint Pablo', 'Kanye West', 'The Life of Pablo', 6*60 + 12, 'https://is1-ssl.mzstatic.com/image/thumb/Music126/v4/ab/74/4a/ab744ae9-235f-0a2f-9f8a-74ddee3c339e/16UMGIM37046.rgb.jpg/300x300bb.jpg'),
('All Falls Down', 'Kanye West', 'The College Dropout', 3*60 + 44, 'https://is1-ssl.mzstatic.com/image/thumb/Music118/v4/15/05/09/15050911-a2f1-9ebc-0d16-6e8faad1cf80/00602567924326.rgb.jpg/300x300bb.jpg'),
('Devil in a New Dress', 'Kanye West', 'My Beautiful Dark Twisted Fantasy', 5*60 + 53, 'https://is1-ssl.mzstatic.com/image/thumb/Music124/v4/d1/74/da/d174dacf-5782-dfe2-19f7-ce037dcd0237/00602527584935.rgb.jpg/300x300bb.jpg'),
('No More Parties in LA', 'Kanye West', 'The Life of Pablo', 6*60 + 14, 'https://is1-ssl.mzstatic.com/image/thumb/Music124/v4/ec/fd/e0/ecfde04e-6db2-e55e-41fe-83c87a52b16e/00602547908339.rgb.jpg/300x300bb.jpg'),
('Jesus Walks', 'Kanye West', 'The College Dropout', 3*60 + 14, 'https://is1-ssl.mzstatic.com/image/thumb/Music118/v4/15/05/09/15050911-a2f1-9ebc-0d16-6e8faad1cf80/00602567924326.rgb.jpg/300x300bb.jpg'),
('Off the Grid', 'Kanye West', 'Donda', 5*60 + 39, 'https://is1-ssl.mzstatic.com/image/thumb/Music125/v4/62/13/7b/62137b3f-7722-59f5-2ee1-b5aff9426869/21UMGIM64738.rgb.jpg/300x300bb.jpg'),
('Runaway', 'Kanye West', 'My Beautiful Dark Twisted Fantasy', 9*60 + 8, 'https://is1-ssl.mzstatic.com/image/thumb/Music124/v4/d1/74/da/d174dacf-5782-dfe2-19f7-ce037dcd0237/00602527584935.rgb.jpg/300x300bb.jpg'),
('Life of the Party', 'Kanye West', 'Donda (Deluxe)', 6*60 + 32, 'https://is1-ssl.mzstatic.com/image/thumb/Music116/v4/cf/a7/f9/cfa7f9be-2d62-89a4-19bf-26276ab39f16/21UMGIM64738.rgb.jpg/300x300bb.jpg'),
('Stronger', 'Kanye West', 'Graduation', 5*60 + 12, 'https://is1-ssl.mzstatic.com/image/thumb/Music128/v4/39/25/2d/39252d65-2d50-b991-0962-f7a98a761271/00602517483507.rgb.jpg/300x300bb.jpg'),
('Bound 2', 'Kanye West', 'Yeezus', 3*60 + 49, 'https://is1-ssl.mzstatic.com/image/thumb/Music115/v4/3c/56/e7/3c56e717-06a0-b67d-e694-9b6e6e43a5a8/13UAAIM08444.rgb.jpg/300x300bb.jpg'),
('FATHER', 'Kanye West', 'BULLY', 2*60 + 49, 'https://is1-ssl.mzstatic.com/image/thumb/Music221/v4/4b/38/d1/4b38d146-381d-ace2-73df-24074576e62b/656465138828_cover.jpg/300x300bb.jpg'),
('ALL THE LOVE', 'Kanye West', 'BULLY', 3*60 + 49, 'https://is1-ssl.mzstatic.com/image/thumb/Music221/v4/4b/38/d1/4b38d146-381d-ace2-73df-24074576e62b/656465138828_cover.jpg/300x300bb.jpg');

-- The Weeknd
insert into musica (titulo, artista, album, duracao, capa) values
('Timeless', 'The Weeknd', 'Hurry Up Tomorrow', 4*60 + 16, 'https://is1-ssl.mzstatic.com/image/thumb/Music221/v4/13/fd/a3/13fda38d-fc63-ddc3-1cf2-c09251adc532/25UMGIM09489.rgb.jpg/300x300bb.jpg');

-- Travis Scott
insert into musica (titulo, artista, album, duracao, capa) values
('KICK OUT', 'Travis Scott', 'JACKBOYS 2', 2*60 + 50, 'https://is1-ssl.mzstatic.com/image/thumb/Music221/v4/bb/00/09/bb0009b4-37e3-b924-b703-eb3d3a7f362d/196873402772.jpg/300x300bb.jpg'),
('90210', 'Travis Scott', 'Rodeo', 5*60 + 39, 'https://is1-ssl.mzstatic.com/image/thumb/Music221/v4/6d/fb/f1/6dfbf17d-4032-f585-35ad-f3f9b6859cd9/886445460421.jpg/300x300bb.jpg');

-- Don Toliver
insert into musica (titulo, artista, album, duracao, capa) values
('Tiramisu', 'Don Toliver', 'Tiramisu', 2*60 + 19, 'https://is1-ssl.mzstatic.com/image/thumb/Music211/v4/dc/23/e6/dc23e6c0-07bd-0ce7-6ce5-18c8bf22ed77/075679600691.jpg/300x300bb.jpg');

-- Yeat
insert into musica (titulo, artista, album, duracao, capa) values
('Griddlë', 'Yeat', 'ADL', 2*60 + 37, 'https://is1-ssl.mzstatic.com/image/thumb/Music211/v4/fc/3e/1c/fc3e1c95-df92-f28c-5e93-ba37efa60e8a/26UMGIM24390.rgb.jpg/300x300bb.jpg');

-- Ken Carson
insert into musica (titulo, artista, album, duracao, capa) values
('ss', 'Ken Carson', 'A Great Chaos', 3*60 + 4, 'https://is1-ssl.mzstatic.com/image/thumb/Music221/v4/d0/ce/64/d0ce644d-36b3-e9dd-af89-6832e1581257/23UM1IM16968.rgb.jpg/300x300bb.jpg');

-- A$AP Rocky
insert into musica (titulo, artista, album, duracao, capa) values
('PUNK ROCKY', 'A$AP Rocky', 'Don''t Be Dumb', 3*60 + 54, 'https://is1-ssl.mzstatic.com/image/thumb/Music211/v4/58/99/f1/5899f1b4-674b-3033-9e12-14348a9de396/196873986029.jpg/300x300bb.jpg');

-- Tyler, The Creator
insert into musica (titulo, artista, album, duracao, capa) values
('EARFQUAKE', 'Tyler, The Creator', 'IGOR', 3*60 + 10, 'https://is1-ssl.mzstatic.com/image/thumb/Music125/v4/0c/06/05/0c060581-6242-6a2a-a677-20170f2cf8da/886447710180.jpg/300x300bb.jpg');

-- slayr
insert into musica (titulo, artista, album, duracao, capa) values
('Eyesight', 'slayr', 'Half Blood (BloodLuxe)', 2*60 + 25, 'https://is1-ssl.mzstatic.com/image/thumb/Music211/v4/f0/9d/c3/f09dc362-9480-f24d-53e5-81706c145fa9/196874129357.jpg/300x300bb.jpg');

-- EsDeeKid
insert into musica (titulo, artista, album, duracao, capa) values
('4 Raws', 'EsDeeKid', 'Rebel', 2*60 + 27, 'https://is1-ssl.mzstatic.com/image/thumb/Music211/v4/48/3f/42/483f423c-56c3-597f-90ab-f1c875af89de/5034644741581.jpg/300x300bb.jpg'),
('5am', 'EsDeeKid', 'Rebel', 2*60 + 2, 'https://is1-ssl.mzstatic.com/image/thumb/Music211/v4/48/3f/42/483f423c-56c3-597f-90ab-f1c875af89de/5034644741581.jpg/300x300bb.jpg');

-- Tim Maia
insert into musica (titulo, artista, album, duracao, capa) values
('Me Dê Motivo', 'Tim Maia', 'O Descobridor dos Sete Mares', 5*60 + 35, 'https://is1-ssl.mzstatic.com/image/thumb/Music114/v4/02/dc/8e/02dc8e47-d6f3-3aea-43d0-7d6033e7dd84/18UMGIM44922.rgb.jpg/300x300bb.jpg'),
('O Descobridor dos Sete Mares', 'Tim Maia', 'O Descobridor dos Sete Mares', 4*60 + 25, 'https://is1-ssl.mzstatic.com/image/thumb/Music114/v4/02/dc/8e/02dc8e47-d6f3-3aea-43d0-7d6033e7dd84/18UMGIM44922.rgb.jpg/300x300bb.jpg'),
('Acenda o Farol', 'Tim Maia', 'Disco Club', 3*60 + 11, 'https://is1-ssl.mzstatic.com/image/thumb/Music124/v4/d5/99/a9/d599a981-671c-e46d-eb4d-e1df91918cb4/809274001566.jpg/300x300bb.jpg');

-- Racionais MC's
insert into musica (titulo, artista, album, duracao, capa) values
('Jesus Chorou', 'Racionais MC''s', 'Nada Como um Dia Após o Outro Dia', 7*60 + 51, 'https://is1-ssl.mzstatic.com/image/thumb/Music122/v4/3f/ca/fd/3fcafdad-07c1-c752-7878-39dfd32b3b28/0.jpg/300x300bb.jpg'),
('Tô Ouvindo Alguém Me Chamar', 'Racionais MC''s', 'Sobrevivendo no Inferno', 11*60 + 13, 'https://is1-ssl.mzstatic.com/image/thumb/Music124/v4/54/5a/8d/545a8d92-9f62-c4f7-fdf3-7b073291144c/0.jpg/300x300bb.jpg'),
('Capítulo 4, Versículo 3', 'Racionais MC''s', 'Sobrevivendo no Inferno', 8*60 + 7, 'https://is1-ssl.mzstatic.com/image/thumb/Music124/v4/54/5a/8d/545a8d92-9f62-c4f7-fdf3-7b073291144c/0.jpg/300x300bb.jpg'),
('Diário de um Detento', 'Racionais MC''s', 'Sobrevivendo no Inferno', 7*60 + 31, 'https://is1-ssl.mzstatic.com/image/thumb/Music124/v4/54/5a/8d/545a8d92-9f62-c4f7-fdf3-7b073291144c/0.jpg/300x300bb.jpg');

-- Emicida
insert into musica (titulo, artista, album, duracao, capa) values
('Levanta e Anda', 'Emicida', 'O Glorioso Retorno de Quem Nunca Esteve Aqui', 2*60 + 30, 'https://is1-ssl.mzstatic.com/image/thumb/Music113/v4/71/0c/63/710c63b7-4ee8-28a3-ad79-c10666bb1af6/8429006397853.jpg/300x300bb.jpg'),
('Hoje Cedo', 'Emicida', 'O Glorioso Retorno de Quem Nunca Esteve Aqui', 3*60 + 14, 'https://is1-ssl.mzstatic.com/image/thumb/Music113/v4/71/0c/63/710c63b7-4ee8-28a3-ad79-c10666bb1af6/8429006397853.jpg/300x300bb.jpg'),
('Zica, Vai Lá', 'Emicida', 'Doozicabraba e a Revolução Silenciosa', 4*60 + 2, 'https://is1-ssl.mzstatic.com/image/thumb/Music221/v4/d9/f2/31/d9f23101-c74e-7805-4c91-f9a102cb7194/8429006397839.jpg/300x300bb.jpg'),
('Alma Gêmea', 'Emicida', 'O Glorioso Retorno de Quem Nunca Esteve Aqui', 4*60 + 0, 'https://is1-ssl.mzstatic.com/image/thumb/Music113/v4/71/0c/63/710c63b7-4ee8-28a3-ad79-c10666bb1af6/8429006397853.jpg/300x300bb.jpg'),
('Passarinhos', 'Emicida', 'Sobre Crianças, Quadris, Pesadelos e Lições de Casa...', 3*60 + 42, 'https://is1-ssl.mzstatic.com/image/thumb/Music123/v4/96/52/43/96524322-c2bc-23a1-0b8c-f84e00e01a93/8429006397709.jpg/300x300bb.jpg'),
('Mãe', 'Emicida', 'Sobre Crianças, Quadris, Pesadelos e Lições de Casa...', 4*60 + 58, 'https://is1-ssl.mzstatic.com/image/thumb/Music123/v4/96/52/43/96524322-c2bc-23a1-0b8c-f84e00e01a93/8429006397709.jpg/300x300bb.jpg');

-- Rael
insert into musica (titulo, artista, album, duracao, capa) values
('Envolvidão', 'Rael', 'Diversoficando', 3*60 + 26, 'https://is1-ssl.mzstatic.com/image/thumb/Music114/v4/bd/57/d0/bd57d0f2-1d83-52c3-6acc-eb2d8d753880/8429006397785.jpg/300x300bb.jpg'),
('Ela Me Faz', 'Rael', 'Ainda Bem Que Eu Segui as Batidas do Meu Coração', 2*60 + 59, 'https://is1-ssl.mzstatic.com/image/thumb/Music221/v4/b0/ac/c6/b0acc66a-64bb-0085-88d9-301625964064/8429006397778.jpg/300x300bb.jpg'),
('Ser Feliz', 'Rael', 'Diversoficando', 3*60 + 10, 'https://is1-ssl.mzstatic.com/image/thumb/Music114/v4/bd/57/d0/bd57d0f2-1d83-52c3-6acc-eb2d8d753880/8429006397785.jpg/300x300bb.jpg'),
('Rouxinol', 'Rael', 'Rouxinol', 3*60 + 13, 'https://is1-ssl.mzstatic.com/image/thumb/Music123/v4/fe/74/1f/fe741f2d-7cd5-8add-9946-aa8f9cea0753/8429006451500.jpg/300x300bb.jpg');

-- Rashid
insert into musica (titulo, artista, album, duracao, capa) values
('Mil Cairão', 'Rashid', 'Confundindo Sábios', 4*60 + 3, 'https://is1-ssl.mzstatic.com/image/thumb/Music4/v4/ea/df/89/eadf8901-93f3-f6c4-19df-3ffd827c9e96/0.jpg/300x300bb.jpg');

-- Exaltasamba
insert into musica (titulo, artista, album, duracao, capa) values
('Telegrama', 'Exaltasamba', 'Luz do Desejo', 3*60 + 40, 'https://is1-ssl.mzstatic.com/image/thumb/Music114/v4/96/d2/8a/96d28afe-bfb0-2dba-ec7d-0d1eaf0249d3/14UMGIM24716.rgb.jpg/300x300bb.jpg'),
('Gamei', 'Exaltasamba', 'Luz do Desejo', 4*60 + 14, 'https://is1-ssl.mzstatic.com/image/thumb/Music114/v4/96/d2/8a/96d28afe-bfb0-2dba-ec7d-0d1eaf0249d3/14UMGIM24716.rgb.jpg/300x300bb.jpg'),
('Tá Vendo Aquela Lua', 'Exaltasamba', '25 Anos (Ao Vivo)', 3*60 + 16, 'https://is1-ssl.mzstatic.com/image/thumb/Music124/v4/51/97/69/519769f2-c11f-729c-d354-2a704a95ac14/889845057055.jpg/300x300bb.jpg'),
('É No Pagode', 'Exaltasamba', '25 Anos (Ao Vivo)', 3*60 + 5, 'https://is1-ssl.mzstatic.com/image/thumb/Music124/v4/51/97/69/519769f2-c11f-729c-d354-2a704a95ac14/889845057055.jpg/300x300bb.jpg');


select * from usuario;
select * from musica;
select * from curtida;