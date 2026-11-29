var database = require("../database/config");

function listar() {
    var instrucaoSql = `
        SELECT idMusica, titulo, artista, album, duracao, capa FROM musica;
    `;
    console.log("Executando a instrução SQL: \n" + instrucaoSql);
    return database.executar(instrucaoSql);
}

module.exports = {
    listar
};
