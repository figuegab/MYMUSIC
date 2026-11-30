var database = require("../database/config");

function listar(idUsuario) {
    var instrucaoSql = `
        select m.idMusica, m.titulo, m.artista, m.album, m.duracao, m.capa,
               c.fkUsuario as curtiu
        from musica as m
        left join curtida as c
            on c.fkMusica = m.idMusica and c.fkUsuario = '${idUsuario}'
        order by m.idMusica;
    `;
    console.log("Executando a instrução SQL: \n" + instrucaoSql);
    return database.executar(instrucaoSql);
}

module.exports = {
    listar
};