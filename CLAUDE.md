# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Contexto

Projeto Individual da SPTech: website com formulário de cadastro sobre um tema pessoal, baseado no template "web-data-viz" (Node.js + Express + MySQL + HTML/CSS/JS puro). Código, comentários e respostas em **português**.

Apresentação final para a banca: entre **30/11 e 04/12/2026** (10 min). Cronograma do curso: Home → Cadastro & Login + for/vetor → Dashboard → PPT.

## Regras do professor (OBRIGATÓRIAS — fonte: `DOCUMENTOS_DE_APOIO/instrucoes Projeto Individual.pdf`)

- **Respeitar a arquitetura do código legado** e usar só as tecnologias dos materiais de apoio. Nada fora do material sem aprovação prévia do professor. Antes de sugerir qualquer biblioteca, padrão ou técnica que não esteja no template ou em `DOCUMENTOS_DE_APOIO/`, **avise o usuário que está fora do material** e não aplique sem confirmação.
- **Não gerar o projeto inteiro.** Gerar trechos dentro da arquitetura, um passo por vez, e **explicar cada trecho** — o aluno precisa saber explicar qualquer linha, fazer alteração ao vivo e desenhar o fluxo front → back → banco. Código que ele não sabe explicar "não conta como entregue".
- **Diário de Prompts (obrigatório):** ao final de cada tarefa, entregue um resumo curto pronto para colar no diário: o que foi pedido, o que foi usado/alterado (arquivos), e o assistente usado (Claude Code, com o nome do modelo em uso).
- **Commits frequentes** mostrando a evolução — sugira um commit (com mensagem em português) ao fim de cada etapa funcional, mas só faça commit se o usuário pedir.
- O projeto deve aplicar: modelo lógico com **relacionamentos** (não só a tabela `usuario`), comandos SQL, **variáveis, funções, condicionais, repetições (for) e vetores** em JS, **cálculos matemáticos**, e um **dashboard com indicadores**. O BD roda numa **VM Linux** em produção (`.env`).

## Comandos

- `npm install` / `npm run dev` (nodemon) / `npm start`
- Banco: script em `src/database/db_projeto_individual.sql` — todo `create table` novo deve ser adicionado nele.
- Sem testes, lint ou build. Verificação = subir o servidor e testar no navegador.

## Ambiente

- O projeto usa só o `.env`, com `var ambiente_processo = 'producao';` no topo do `app.js`. O `.env.dev` foi removido; a opção `'desenvolvimento'` só funciona se ele for recriado.
- `AMBIENTE_PROCESSO` precisa ser exatamente `desenvolvimento` ou `producao`, senão `database.executar` rejeita toda query.
- O `.env` contém credenciais — não copie os valores para outros arquivos.

## Arquitetura — modelo OBRIGATÓRIO para novas funcionalidades

Seguir exatamente `DOCUMENTOS_DE_APOIO/PASSO_A_PASSO_CRIAR_ROTA_NA_API.md`. Para um recurso `xxx`:

1. **app.js** — `var xxxRouter = require("./src/routes/xxx");` junto dos outros requires e `app.use("/xxx", xxxRouter);` junto dos outros `app.use`.
2. **src/routes/xxx.js** — `var express = require("express"); var router = express.Router();`, require do controller, rotas no formato:
   ```js
   router.post("/cadastrar", function (req, res) {
       xxxController.cadastrar(req, res);
   });
   router.get("/listar", function (req, res) {
       xxxController.listar(req, res);
   });
   module.exports = router;
   ```
   Parâmetros na URL usam `/:id` e são lidos com `req.params.id`.
3. **src/controllers/xxxController.js** — `var xxxModel = require("../models/xxxModel");`. Cada função: lê `req.body.campoServer` em `var`s, valida com `if (campo == undefined) { res.status(400).send("Seu campo está undefined!"); } else if ...`, chama o model com `.then(function (resultado) { res.status(200).json(resultado); }).catch(function (erro) { console.log(erro); res.status(500).json(erro.sqlMessage); })`. Exporta com `module.exports = { f1, f2 }`.
4. **src/models/xxxModel.js** — `var database = require("../database/config")`. Cada função monta `var instrucaoSql = \`...\`;`, faz `console.log("Executando a instrução SQL: \n" + instrucaoSql);` e `return database.executar(instrucaoSql);`. Exporta com `module.exports`.

Estilo: `var` e `function` (não arrow functions/const/async-await), `.then()/.catch()`, nomes em português, valores interpolados no SQL com `'${valor}'` como no template. Não refatorar nem "modernizar" código existente.

`src/database/config.js` abre e fecha uma conexão MySQL a cada query — não alterar.

## Front-end

- `public/` servido estaticamente; páginas HTML com `<script>` inline no final. CSS: `home.css` (variáveis, fontes, header, footer — carregado em todas as páginas) + `acesso.css` (login/cadastro) ou `area.css` (biblioteca/dashboard); `adicionar.html` usa os dois. O `estilo.css` do template foi removido.
- Chamadas à API: `fetch("/recurso/acao", { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ campoServer: campoVar }) }).then(function (resposta) { if (resposta.ok) { resposta.json().then(...) } else { resposta.text().then(...) } })`. **Os campos do body terminam em `Server`** e o controller lê exatamente esses nomes.
- Validação de formulário é feita em JavaScript no HTML, antes do `fetch` (exigência do desafio).
- Sessão em `sessionStorage` (`ID_USUARIO`, `NOME_USUARIO`, `EMAIL_USUARIO`), gravada no login. Use `sessionStorage.ID_USUARIO` para associar registros ao usuário logado.
- `public/js/sessao.js`: `validarSessao()` (precisa de `#b_usuario`) e `limparSessao()`. Páginas logadas chamam `validarSessao()` no `onload`.
- Login redireciona para `./biblioteca.html`. A Home não tem funções da biblioteca (curtir etc.); essas ficam só em `biblioteca.html`.
- Músicas: rota `/musica` (`listar` e `cadastrar`). O cadastro é feito em `adicionar.html`; o play da biblioteca abre uma pesquisa no Spotify com título e artista (nada é gravado no banco).

## Padrões dos materiais de apoio (usar como modelo quando o recurso for pedido)

- **Gráficos/Dashboard** (`exemplo_criacao_grafico_estatico/`): Chart.js via CDN `<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>`, `<canvas id="...">`, `<body onload="obterDados()">`; `obterDados()` faz `fetch` numa rota GET e chama `plotarGraficoX(dados)`, que monta vetores com `for (var i = 0; i < dados.length; i++) { labels.push(...); valores.push(...); }` e cria `new Chart(ctx, { type: 'line'|'bar', data: { labels, datasets: [...] } })`. Indicadores (KPIs) com cálculos (soma, média, %) devem vir de `SELECT` com `COUNT/SUM/AVG/GROUP BY` ou de laços `for` no front.
- **Quiz** (`exemplo_de_quiz/`): vetor de objetos `{ pergunta, alternativaA..D, alternativaCorreta }`, variáveis globais de placar, funções `iniciarQuiz/submeter/checarResposta/avancar/finalizarJogo`, porcentagem de acertos com `Math.round`. Para salvar resultado, criar rota/controller/model no padrão acima.
- **Imagens** (`PASSO_A_PASSO_ADICIONAR_UPLOAD_DE_IMAGENS_AO_PROJETO.md`): opção 1 (coluna VARCHAR com URL) é a mais simples; opção 2 usa `multer` (`npm install multer`, `src/config/configUpload.js` salvando em `public/assets/`, rota com `upload.single('foto')`, front com `FormData` sem header JSON); opção 3 (BLOB) não recomendada. Perguntar ao usuário qual opção antes de implementar.

## Pontos de atenção conhecidos

- SQL com valores interpolados e senha em texto puro: é o padrão do template; não mudar a menos que o usuário peça (e avisar que seria fora do material).
- `src/routes/index.js` usa `res.render("index")` sem view engine; `/` funciona porque o `express.static` serve `public/index.html` antes.
