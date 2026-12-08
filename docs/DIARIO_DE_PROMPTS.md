# Diário de Prompts — Projeto Individual SPTech 2026.2

**Projeto:** My Music (cadastro, login, biblioteca com curtidas e play, adição de músicas e dashboard)
**Repositório:** https://github.com/figuegab/projeto-individual-2026
**Período registrado:** 24/11/2026 a 01/12/2026
**Assistente:** Claude Code (VS Code), com os modelos Claude Opus 5.5 (24/11 a 29/11) e Claude Sonnet 5.5 (29/11 a 30/11)

## Minha participação

- Antes do período deste diário, comecei o banco, a função de cadastro e a página de login (commits de 15/11).
- Levei meu protótipo para a construção da Home.
- Revisei meu modelo lógico, com dúvidas sobre a relação N:N, a tabela fraca e as cardinalidades.
- Apliquei o MD5 no cadastro e no login (`usuarioModel.js`).
- Implementei as curtidas a partir das orientações: reconstruí a função do coração com `if` e propus usar `join` na listagem.
- Escrevi tentativas de consultas da dashboard e apliquei os ajustes sugeridos.
- Montei o back-end e o `fetch` das KPIs e dos gráficos com orientação e validação da IA.
- Escrevi o controller, a rota e o JavaScript de adicionar música com orientação, e corrigi os erros apontados.
- Apliquei a linha do botão de play, passada pela IA a partir da minha ideia de usar uma pesquisa no Spotify.
- Escolhi as músicas do acervo e gerei as logos do projeto.
- Escrevi a documentação do projeto (contexto, objetivo, justificativa, desafios e agradecimentos) e separei as fotos.
- Tomei decisões como fazer as páginas antes das rotas, criar uma página separada para adicionar músicas e definir as cores e os limites dos gráficos.

## Como a IA foi usada

| Uso | Significado |
|---|---|
| **IA sugeriu** | Mostrou código, roteiro ou correção; o que aproveitei, eu mesmo apliquei |
| **IA explicou** | Dúvida, análise, validação ou planejamento, sem alterar código |
| **IA escreveu trechos** | Criou, alterou ou apagou arquivos ou dados diretamente, a meu pedido |

## 1. Desenvolvimento que apliquei (IA sugeriu)

| Data | O que trabalhei | Apoio recebido |
|---|---|---|
| 29/11 | Senha com MD5 | Direcionamento para alterar o model |
| 29/11 | Curtidas: gravar, remover e manter o coração ativo | Roteiro das rotas, uso do `.then`, `left join` e correção de erro |
| 29/11 | Consultas das KPIs (minutos, curtidas e artista favorito) | Ajustes com `ifnull`, `join`, `group by`, `order by` e `limit` |
| 29/11 | Rotas, controller e `fetch` das KPIs | Orientação pelo passo a passo do curso e correções |
| 29/11 e 30/11 | Gráficos da dashboard | Orientação nas consultas, funções do controller e correções na model |
| 30/11 | Adicionar música: controller, rota e JavaScript | Roteiro, validações e explicação dos erros (parâmetros, endereço da rota, `Number` e escopo do `let`) |
| 30/11 | Botão de play na biblioteca | Linha do link para a pesquisa no Spotify e explicação |

## 2. Estudo e planejamento (IA explicou)

| Data | O que perguntei ou validei |
|---|---|
| 28/11 | Modelagem: curtidas, duração das músicas, tabela `artista`, relacionamentos e requisitos |
| 28/11 | Trello, Figma, plano até a apresentação e uso de `.env` e MD5 |
| 29/11 | Capas por arquivo ou link, arquivos do template, `.mwb` e CSS apagado |
| 29/11 | MD5: validação do model, usuários antigos e mensagem de cadastro que sumiu |
| 29/11 | Curtidas: validação do que fiz, função do coração, `NULL` no `left join` e id pela URL |
| 29/11 | Ideias para a dashboard, próximos passos e conversão de segundos |
| 30/11 | Adicionar música: tamanho, viabilidade, documentos de apoio e página separada |
| 30/11 | Plano do botão de play, escolha do link genérico e tarefas pendentes |

## 3. O que a IA escreveu

| Data | Pedido | Arquivos ou dados |
|---|---|---|
| 24/11 e 25/11 | Instruções para a IA com as regras do curso | `CLAUDE.md` |
| 25/11 e 26/11 | Home a partir da minha especificação e protótipo, sorteio de artista e ajustes | `index.html`, `home.css`, `home.js` |
| 26/11 | Visual do login e página de cadastro | `login.html`, `cadastro.html`, `acesso.css` |
| 29/11 | Biblioteca e dashboard (com dados temporários) | `biblioteca.html`, `dashboard.html`, `area.css`, `login.html`, `CLAUDE.md` |
| 29/11 | Rota de listagem das músicas | `app.js`, rota, controller e model de músicas, `biblioteca.html` |
| 28/11 a 30/11 | Script do banco, capas, consultas e dados fictícios | `db_projeto_individual.sql` |
| 29/11 | Exclusão de imagens do template e `estilo.css` (entendeu uma informação minha como pedido) | arquivos do template |
| 30/11 | Prompt para o Canva e roteiro da apresentação | `PROMPT_CANVA.md`, `ROTEIRO_APRESENTACAO.md` |
| 30/11 | Aplicar a logo, o ícone e o nome My Music | cinco páginas, `home.css`, imagens em `assets/icon`, documentos |
| 30/11 | Logo no terminal e correção de um erro de sintaxe | `app.js` |
| 30/11 | Mensagens de sucesso em verde e footers padronizados | páginas HTML, `acesso.css` |
| 30/11 | README com capturas de tela | `README.md`, `docs/imagens/` |
| 30/11 | Unificar a configuração no `.env` | `.env`, `.env.dev` (apagado), `app.js`, `README.md` |
| 30/11 | Corrigir ids das curtidas fictícias, adicionar 67 músicas com capas e organizar por artista | `db_projeto_individual.sql` e banco |
| 30/11 | Limites, cores e descrição dos gráficos | `dashboardModel.js`, `dashboard.html`, `README.md` |
| 30/11 | Model e tela de adicionar música | `musicaModel.js`, `adicionar.html`, `acesso.css`, `biblioteca.html`, `dashboard.html` |
| 30/11 | Padronizar a rota como `musica` | `app.js`, `musica.js`, `biblioteca.html`, `musicaController.js`, `README.md` |
| 30/11 | Coluna e estilo do botão de play | `biblioteca.html`, `area.css` |
| 30/11 | Enxugar e atualizar este diário e o roteiro | `DIARIO_DE_PROMPTS.md`, `ROTEIRO_APRESENTACAO.md` |
| 30/11 | Atualizar os documentos restantes | `PROMPT_CANVA.md`, `README.md`, `models.sql`, `CLAUDE.md` |
| 30/11 | Incluir os ODS 4 e 10, escolhidos por mim, no roteiro e no prompt do Canva | `ROTEIRO_APRESENTACAO.md`, `PROMPT_CANVA.md` |
| 30/11 | Revisar e complementar minha documentação, e atualizar Home, README e apresentação a partir dela | documentação em Word, `index.html`, `home.css`, `README.md`, `ROTEIRO_APRESENTACAO.md`, `PROMPT_CANVA.md`, fotos e capturas |
| 30/11 | Capturas da biblioteca e da dashboard e inclusão dos detalhes que informei | documentação em Word, `README.md`, `ROTEIRO_APRESENTACAO.md`, `PROMPT_CANVA.md`, `docs/imagens/` |
| 01/12 | Montar os slides em PowerPoint com minhas fotos e capturas, com as falas do roteiro nas notas | apresentação em `.pptx` e PDF, `ROTEIRO_APRESENTACAO.md` |
| 01/12 | Remover os comentários do código do site | 18 arquivos em `public/`, `src/` e `app.js` |
| 01/12 | Criar o slide de próximos passos a partir do meu checklist do Trello | apresentação em `.pptx` |
| 01/12 | Colocar a foto do show na Home | `index.html`, `home.css`, `show.jpg` |

Parte desses arquivos foi modificada por mim depois.

## Recursos fora do material de apoio

| Recurso | Situação |
|---|---|
| Senha com `MD5()` no MySQL | Mudança pré-aprovada; aplicada por mim |
| `target="_blank"` no link do play | Atributo HTML não encontrado nos materiais; aplicado por mim |
