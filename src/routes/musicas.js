var express = require("express");
var router = express.Router();

var musicaController = require("../controllers/musicaController");

// GET /musicas/listar -> devolve todas as músicas do acervo
router.get("/listar", function (req, res) {
    musicaController.listar(req, res);
});

module.exports = router;
