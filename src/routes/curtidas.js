var express = require("express");
var router = express.Router();

var curtidasController = require("../controllers/curtidasController");

router.post("/curtir", function (req, res) {
    curtidasController.curtirAndDescurtir(req, res);
});

module.exports = router;
