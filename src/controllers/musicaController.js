var musicaModel = require("../models/musicaModel");

// function listar(req, res) {
//     // Não recebe nenhum dado do front, então não há o que validar
//     musicaModel.listar()
//         .then(function (resultado) {
//             // resultado é um vetor com uma linha da tabela por posição
//             res.status(200).json(resultado);
//         })
//         .catch(function (erro) {
//             console.log(erro);
//             console.log("\nHouve um erro ao listar as músicas! Erro: ", erro.sqlMessage);
//             res.status(500).json(erro.sqlMessage);
//         });
// }

function listar(req, res) {
    var idUsuario = req.params.idUsuario; // vem da URL: /musicas/listar/1

    if (idUsuario == undefined) {
        res.status(400).send("O usuário está undefined");
    } else {
        musicaModel.listar(idUsuario)
            .then(function (resultado) {
                res.status(200).json(resultado);
            })
            .catch(function (erro) {
                console.log(erro);
                console.log("\nHouve um erro ao listar as músicas! Erro: ", erro.sqlMessage);
                res.status(500).json(erro.sqlMessage);
            });
    }
}

module.exports = {
    listar
};
