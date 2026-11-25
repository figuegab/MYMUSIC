// ===================================================================
// home.js — funções da página inicial (index.html)
// ===================================================================

// Vetor de objetos com as faixas exibidas na Home.
// Por enquanto os dados estão fixos aqui. Depois, eles podem vir do banco
// com um fetch("/musicas/listar"), seguindo o padrão route -> controller -> model.
var faixas = [
    { artista: "carti", titulo: "Sky", album: "Whole Lotta Red" },
    { artista: "carti", titulo: "Stop Breathing", album: "Whole Lotta Red" },
    { artista: "carti", titulo: "Magnolia", album: "Playboi Carti" },

    { artista: "michael", titulo: "Don't Stop 'Til You Get Enough", album: "Off the Wall" },
    { artista: "michael", titulo: "Rock with You", album: "Off the Wall" },
    { artista: "michael", titulo: "Off the Wall", album: "Off the Wall" },

    { artista: "bob", titulo: "Redemption Song", album: "Legend" },
    { artista: "bob", titulo: "Could You Be Loved", album: "Legend" },
    { artista: "bob", titulo: "Is This Love", album: "Legend" }
];

// Chamada no onload do <body>
function iniciarHome() {
    exibirFaixas();
    atualizarLinkEntrar();
}

// Percorre o vetor "faixas" com um for e coloca cada faixa
// na lista (<ul>) do artista correspondente: faixas_carti, faixas_michael ou faixas_bob
function exibirFaixas() {
    for (var i = 0; i < faixas.length; i++) {
        var faixa = faixas[i];
        var lista = document.getElementById("faixas_" + faixa.artista);

        lista.innerHTML += `
            <li class="faixa">
                <span><strong>${faixa.titulo}</strong> — ${faixa.album}</span>
                <span class="faixa-acoes">
                    <button onclick="curtirFaixa(${i})">♥ Curtir</button>
                    <button onclick="comentarFaixa(${i})">Comentar</button>
                </span>
            </li>
        `;
    }
}

// Verifica se existe usuário logado (dados gravados no sessionStorage pelo login.html)
function usuarioEstaLogado() {
    return sessionStorage.ID_USUARIO != undefined;
}

// Se estiver logado, troca o texto "Entrar" pelo nome do usuário
// e faz o link levar para a área logada em vez do login
function atualizarLinkEntrar() {
    var textoEntrar = document.getElementById("texto_entrar");
    var linkEntrar = textoEntrar.parentElement; // o <a> que envolve o texto

    if (usuarioEstaLogado()) {
        textoEntrar.innerHTML = sessionStorage.NOME_USUARIO;
        linkEntrar.href = "biblioteca.html";
    }
}

// Botão "Minha conexão ↗": leva para a área logada ou para o login
function irParaAreaLogada() {
    if (usuarioEstaLogado()) {
        window.location = "biblioteca.html";
    } else {
        window.location = "login.html";
    }
}

// Curtir e comentar só funcionam para quem está logado.
// Quando as rotas existirem, aqui entrará o fetch para a API.
function curtirFaixa(indice) {
    if (!usuarioEstaLogado()) {
        alert("Entre na sua conta para curtir \"" + faixas[indice].titulo + "\".");
        window.location = "login.html";
    } else {
        // Futuro: fetch("/curtidas/curtir", { method: "POST", ... })
        window.location = "biblioteca.html";
    }
}

function comentarFaixa(indice) {
    if (!usuarioEstaLogado()) {
        alert("Entre na sua conta para comentar \"" + faixas[indice].titulo + "\".");
        window.location = "login.html";
    } else {
        // Futuro: fetch("/comentarios/cadastrar", { method: "POST", ... })
        window.location = "biblioteca.html";
    }
}

// Botão do footer: rola a página até o topo de forma suave
function voltarAoTopo() {
    window.scrollTo({ top: 0, behavior: "smooth" });
}
