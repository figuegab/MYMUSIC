var curtidasModel = require("../models/curtidasModel");

function curtirAndDescurtir(req, res) {
    var idMusica = req.body.musicaServer;
    var idUsuario = req.body.usuarioServer;

    if (idMusica == undefined) {
        res.status(400).send("A música está undefined");
    } else if (idUsuario == undefined) {
        res.status(400).send("O usuário está undefined");
    } else {
        curtidasModel.verificarSeCurtiu(idMusica, idUsuario)
            .then(function (resultado) {
                // resultado é um vetor de linhas: [ { curtiu: 0 } ]
                if (resultado[0].curtiu == 0) {
                    return curtidasModel.curtir(idMusica, idUsuario);
                } else {
                    return curtidasModel.descurtir(idMusica, idUsuario);
                }
            })
            .then(function (resultado) {
                // só chega aqui depois que o insert ou o delete terminar
                res.status(200).json(resultado);
            })
            .catch(function (erro) {
                console.log(erro);
                res.status(500).json(erro.sqlMessage);
            });
    }
}

module.exports = {
    curtirAndDescurtir
}