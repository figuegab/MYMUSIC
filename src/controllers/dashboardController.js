var dashboardModel = require("../models/dashboardModel");

function buscarTotalMinutos(req, res) {
    var idUsuario = req.params.idUsuario;

    if (idUsuario == undefined) {
        res.status(400).send("O usuário está undefined");
    } else {
        dashboardModel.buscarTotalMinutos(idUsuario)
            .then(function (resultado) {
                res.status(200).json(resultado);
            })
            .catch(function (erro) {
                console.log(erro);
                console.log("\nHouve um erro ao buscar total minutos! Erro: ", erro.sqlMessage);
                res.status(500).json(erro.sqlMessage);
            });
    }
}

function buscarTotalCurtidas(req, res) {
    var idUsuario = req.params.idUsuario;

    if (idUsuario == undefined) {
        res.status(400).send("O usuário está undefined");
    } else {
        dashboardModel.buscarTotalCurtidas(idUsuario)
            .then(function (resultado) {
                res.status(200).json(resultado);
            })
            .catch(function (erro) {
                console.log(erro);
                console.log("\nHouve um erro ao buscar total curtidas! Erro: ", erro.sqlMessage);
                res.status(500).json(erro.sqlMessage);
            });
    }
}

function buscarArtistaFavorito(req, res) {
    var idUsuario = req.params.idUsuario;

    if (idUsuario == undefined) {
        res.status(400).send("O usuário está undefined");
    } else {
        dashboardModel.buscarArtistaFavorito(idUsuario)
            .then(function (resultado) {
                res.status(200).json(resultado);
            })
            .catch(function (erro) {
                console.log(erro);
                console.log("\nHouve um erro ao buscar artista favorito! Erro: ", erro.sqlMessage);
                res.status(500).json(erro.sqlMessage);
            });
    }
}

function buscarGraficoMusicasMaisCurtidas(req, res) {
    dashboardModel.buscarGraficoMusicasMaisCurtidas()
        .then(function (resultado) {
            res.status(200).json(resultado);
        })
        .catch(function (erro) {
            console.log(erro);
            console.log("\nHouve um erro ao buscar músicas mais curtidas! Erro: ", erro.sqlMessage);
            res.status(500).json(erro.sqlMessage);
        });
}

function buscarGraficoArtistaMaisCurtidos(req, res) {
    dashboardModel.buscarGraficoArtistaMaisCurtidos()
        .then(function (resultado) {
            res.status(200).json(resultado);
        })
        .catch(function (erro) {
            console.log(erro);
            console.log("\nHouve um erro ao buscar artistas mais curtidos! Erro: ", erro.sqlMessage);
            res.status(500).json(erro.sqlMessage);
        });
}

module.exports = {
    buscarTotalMinutos,
    buscarTotalCurtidas,
    buscarArtistaFavorito,
    buscarGraficoMusicasMaisCurtidas,
    buscarGraficoArtistaMaisCurtidos
};
