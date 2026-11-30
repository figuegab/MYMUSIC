var database = require("../database/config")

function verificarSeCurtiu(idMusica, idUsuario) {
    var instrucaoVerificarSql = `
        select count(*) as curtiu from curtida where fkUsuario = '${idUsuario}' and fkMusica = '${idMusica}';
    `;
    console.log("Executando a instrução SQL: \n" + instrucaoVerificarSql);
    return database.executar(instrucaoVerificarSql);
}

function curtir(idMusica, idUsuario) {
    var instrucaoCurtirSql = `
        insert into curtida (fkUsuario, fkMusica) values (${idUsuario}, ${idMusica});
    `;
    console.log("Executando a instrução SQL: \n" + instrucaoCurtirSql);
    return database.executar(instrucaoCurtirSql);
}

function descurtir(idMusica, idUsuario) {
    var instrucaoDescurtirSql = `
        delete from curtida where fkUsuario = '${idUsuario}' and fkMusica = '${idMusica}';
    `;
    console.log("Executando a instrução SQL: \n" + instrucaoDescurtirSql);
    return database.executar(instrucaoDescurtirSql);
}

module.exports = {
    verificarSeCurtiu,
    curtir,
    descurtir
};