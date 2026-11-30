var express = require("express");
var router = express.Router();

var dashboardController = require("../controllers/dashboardController");

router.get("/minutos/:idUsuario", function (req, res) {
  dashboardController.buscarTotalMinutos(req, res);
});

router.get("/curtidas/:idUsuario", function (req, res) {
    dashboardController.buscarTotalCurtidas(req, res);
});

router.get("/favorito/:idUsuario", function (req, res) {
    dashboardController.buscarArtistaFavorito(req, res);
});

router.get("/graficoMusicas", function (req, res) {
    dashboardController.buscarGraficoMusicasMaisCurtidas(req, res);
});

router.get("/graficoArtistas", function (req, res) {
    dashboardController.buscarGraficoArtistaMaisCurtidos(req, res);
});

module.exports = router;