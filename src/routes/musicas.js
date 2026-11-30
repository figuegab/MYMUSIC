var express = require("express");
var router = express.Router();

var musicaController = require("../controllers/musicaController");

router.get("/listar/:idUsuario", function (req, res) {
    musicaController.listar(req, res);
});

module.exports = router;
