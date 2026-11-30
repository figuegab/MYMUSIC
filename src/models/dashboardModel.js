var database = require("../database/config");

function buscarTotalMinutos(idUsuario) {
    var instrucaoSql = `
    select ifnull(sum(m.duracao), 0) as totalSegundos
    from musica as m
    join curtida as c 
        on c.fkMusica = m.idMusica 
    join usuario as u
        on c.fkUsuario = u.id
    where u.id = '${idUsuario}';
    `;
    console.log("Executando a instrução SQL: \n" + instrucaoSql);
    return database.executar(instrucaoSql);
}

function buscarTotalCurtidas(idUsuario) {
    var instrucaoSql = `
    select count(*) as totalCurtidas
    from curtida
    where fkUsuario = '${idUsuario}';
    `;
    console.log("Executando a instrução SQL: \n" + instrucaoSql);
    return database.executar(instrucaoSql);
}

function buscarArtistaFavorito(idUsuario) {
    var instrucaoSql = `
    select m.artista as artistaFavorito
    from musica as m
    join curtida as c
        on m.idMusica = c.fkMusica
    where c.fkUsuario = '${idUsuario}'
    group by m.artista
    order by sum(m.duracao) desc
    limit 1;
    `;
    console.log("Executando a instrução SQL: \n" + instrucaoSql);
    return database.executar(instrucaoSql);
}

function buscarGraficoMusicasMaisCurtidas() {
    var instrucaoSql = `
    select count(c.fkUsuario) as qtdCurtidas, m.artista as artista, m.titulo as titulo
    from musica as m
    left join curtida as c
        on m.idMusica = c.fkMusica
    group by m.idMusica, m.titulo, m.artista
    order by qtdCurtidas desc, m.titulo
    limit 12;
    `;
    console.log("Executando a instrução SQL: \n" + instrucaoSql);
    return database.executar(instrucaoSql);
}

function buscarGraficoArtistaMaisCurtidos() {
    var instrucaoSql = `
    select count(c.fkUsuario) as qtdCurtidas, m.artista as artista
    from musica as m
    left join curtida as c
        on m.idMusica = c.fkMusica
    group by m.artista
    order by qtdCurtidas desc, artista
    limit 6;
    `;
    console.log("Executando a instrução SQL: \n" + instrucaoSql);
    return database.executar(instrucaoSql);
}

module.exports = {
    buscarTotalMinutos,
    buscarTotalCurtidas,
    buscarArtistaFavorito,
    buscarGraficoMusicasMaisCurtidas,
    buscarGraficoArtistaMaisCurtidos
};