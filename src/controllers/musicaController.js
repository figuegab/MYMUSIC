var musicaModel = require("../models/musicaModel");

function cadastrar(req, res) {
    let titulo = req.body.tituloServer;
    let artista = req.body.artistaServer;
    let album = req.body.albumServer;
    let duracao = req.body.duracaoServer;
    let capa = req.body.capaServer;

    if (titulo == undefined) {
        res.status(400).send("O título está undefined");
    } else if (artista == undefined) {
        res.status(400).send("O artista está undefined");
    } else if (album == undefined) {
        res.status(400).send("O album está undefined");
    } else if (duracao == undefined) {
        res.status(400).send("A duração está undefined");
    } else if (capa == undefined) {
        res.status(400).send("A capa está undefined");
    } else {
        musicaModel.cadastrar(titulo, artista, album, duracao, capa)
            .then(function (resultado) {
                res.status(200).json(resultado);
            })
            .catch(function (erro) {
                console.log(erro);
                console.log("\nHouve um erro ao cadastrar a música! Erro: ", erro.sqlMessage);
                res.status(500).json(erro.sqlMessage);
            });
    }
}

function listar(req, res) {
    var idUsuario = req.params.idUsuario; // vem da URL: /musica/listar/1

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
    listar,
    cadastrar
};
