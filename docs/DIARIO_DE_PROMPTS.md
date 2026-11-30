# Diário de Prompts — Projeto Individual SPTech 2026.2

**Projeto:** Arquivo Musical (cadastro, login, biblioteca de músicas com curtidas e dashboard)
**Repositório:** https://github.com/figuegab/projeto-individual-2026
**Período registrado:** 24/11/2026 a 30/11/2026
**Assistente:** Claude Code (VS Code), com os modelos Claude Opus 5.5 (24/11 a 29/11) e Claude Sonnet 5.5 (29/11 a 30/11)

## Minha participação

- Antes do período deste diário, comecei o banco, a função de cadastro e a página de login (commits de 15/11).
- Levei meu protótipo para a construção da Home.
- Revisei meu modelo lógico, com dúvidas sobre a relação N:N, a tabela fraca e as cardinalidades.
- Apliquei o MD5 no cadastro e no login (`usuarioModel.js`).
- Implementei as curtidas a partir das orientações: reconstruí a função do coração com `if` e propus usar `join` na listagem.
- Escrevi tentativas de consultas da dashboard e apliquei os ajustes sugeridos.
- Montei o back-end e o `fetch` das KPIs e dos gráficos com orientação e validação da IA.
- Tomei decisões do projeto, como fazer as páginas antes das rotas e manter o gráfico de rosca no lugar de uma KPI.

## Como a IA foi usada

| Uso | Significado | Pedidos |
|---|---|---|
| **IA sugeriu** | Mostrou código ou correção; o que aproveitei, eu mesmo apliquei
| **IA explicou** | Dúvida, análise, validação ou planejamento, sem alterar código
| **IA escreveu trechos** | Criou, alterou ou apagou arquivos diretamente com minha permissão

## 1. Desenvolvimento que apliquei (IA sugeriu)

| Data | O que trabalhei | Apoio recebido |
|---|---|---|
| 29/11 | Senha com MD5 | Direcionamento para alterar o model |
| 29/11 | Curtidas: gravar, remover e manter o coração ativo | Roteiro das rotas, uso do `.then`, `left join` e correção de erro |
| 29/11 | Consultas das KPIs (minutos, curtidas e artista favorito) | Ajustes com `ifnull`, `join`, `group by`, `order by` e `limit` |
| 29/11 | Rotas, controller e `fetch` das KPIs | Orientação pelo passo a passo do curso e correções |
| 29/11 e 30/11 | Gráficos da dashboard | Orientação nas consultas, funções do controller e correções na model |

## 2. Estudo e planejamento (IA explicou)

| Data | O que perguntei ou validei |
|---|---|
| 28/11 | Modelagem: curtidas, duração das músicas, tabela `artista`, relacionamentos e requisitos |
| 28/11 | Trello, Figma, plano até a apresentação e uso de `.env` e MD5 |
| 29/11 | Capas por arquivo ou link, arquivos do template, `.mwb` e CSS apagado |
| 29/11 | MD5: validação do model, usuários antigos e mensagem de cadastro que sumiu |
| 29/11 | Curtidas: validação do que fiz, função do coração, `NULL` no `left join` e id pela URL |
| 29/11 | Ideias para a dashboard, próximos passos e conversão de segundos |

## 3. O que a IA escreveu

| Data | Pedido | Arquivos |
|---|---|---|
| 24/11 e 25/11 | Instruções para a IA com as regras do curso | `CLAUDE.md` |
| 25/11 e 26/11 | Home a partir da minha especificação e protótipo, sorteio de artista e ajustes | `index.html`, `home.css`, `home.js` |
| 26/11 | Visual do login e página de cadastro | `login.html`, `cadastro.html`, `acesso.css` |
| 29/11 | Biblioteca e dashboard (com dados temporários) | `biblioteca.html`, `dashboard.html`, `area.css`, `login.html`, `CLAUDE.md` |
| 29/11 | Rota de listagem das músicas | `app.js`, rota, controller e model de músicas, `biblioteca.html` |
| 28/11 a 30/11 | Script do banco, capas, consultas e dados fictícios | `db_projeto_individual.sql` |
| 29/11 | Exclusão de imagens do template e `estilo.css` (entendeu uma informação minha como pedido) | arquivos do template |
| 30/11 | Gerar e depois enxugar este diário | `DIARIO_DE_PROMPTS.md` |

Parte desses arquivos foi modificada por mim depois.

## Recurso fora do material de apoio

Senha com `MD5()` no MySQL: mudança pré-aprovada, aplicada por mim.