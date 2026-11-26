function iniciarHome() {
    atualizarLinkEntrar();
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

// Link "Artistas" do menu: sorteia uma das 3 seções de artista,
// cada uma com 1/3 de chance (33,333%)
function irParaArtistaAleatorio() {
    // Vetor com os ids das seções no index.html
    var secoesArtistas = ["playboi", "michael", "bob"];

    // Math.random() gera um número de 0 até 0,999...
    // Multiplicando por 3 (tamanho do vetor) fica entre 0 e 2,999...
    // Math.floor arredonda para baixo: resultado 0, 1 ou 2, cada um com a mesma chance
    var indiceSorteado = Math.floor(Math.random() * secoesArtistas.length);

    // Pega a seção sorteada e rola a página até ela, de forma suave
    // (o scroll-margin-top do CSS desconta a altura do header fixo)
    var secaoSorteada = document.getElementById(secoesArtistas[indiceSorteado]);
    secaoSorteada.scrollIntoView({ behavior: "smooth" });

    // Impede o link de seguir o href="#artistas" original
    return false;
}

// Botão do footer: rola a página até o topo de forma suave
function voltarAoTopo() {
    window.scrollTo({ top: 0, behavior: "smooth" });
}
