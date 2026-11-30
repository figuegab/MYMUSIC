# Diário de Prompts — Projeto Individual SPTech 2026.2

**Projeto:** Arquivo Musical (website com cadastro, login, biblioteca de músicas com curtidas e dashboard)
**Repositório:** https://github.com/figuegab/projeto-individual-2026
**Período registrado:** 24/11/2026 a 30/11/2026

## Assistentes de IA utilizados

| Assistente | Modelo | Quando |
|---|---|---|
| Claude Code (extensão do VS Code) | Claude Opus 5.5 | Conversa 1: 24/11 a 29/11 |
| Claude Code (extensão do VS Code) | Claude Sonnet 5.5 | Conversa 2: 29/11 a 30/11 |

As conversas foram feitas no VS Code e não têm link compartilhável. Este diário foi montado pelo próprio assistente a partir do registro das duas conversas.

## Como ler a coluna "Uso"

| Marca | Significado |
|---|---|
| **IA escreveu** | O assistente criou ou alterou os arquivos diretamente |
| **IA sugeriu** | O assistente mostrou código ou correção sem editar os arquivos; o que foi aproveitado, eu mesmo apliquei |
| **IA explicou** | Dúvida, análise, validação ou planejamento, sem alteração de código |

---

## 24/11 e 25/11 — Preparação e página Home (Opus 5.5)

| Nº | Hora | O que pedi | Resposta e arquivos | Uso |
|---|---|---|---|---|
| 1 | 24/11 22:14 | Criar o arquivo de instruções para a IA e explicar como construí-lo | Criado `CLAUDE.md` | IA escreveu |
| 2 | 25/11 00:04 | Ler os materiais de apoio, atualizar o arquivo e seguir os modelos do curso | `CLAUDE.md` atualizado com as regras do professor | IA escreveu |
| 3 | 25/11 00:06 | Construir a Home a partir de uma especificação detalhada e do meu protótipo | `index.html`, `css/home.css`, `js/home.js` | IA escreveu |
| 4 | 25/11 00:09 | Enviei a imagem do protótipo | Home refeita para seguir o protótipo (mesmos três arquivos) | IA escreveu |

## 26/11 — Ajustes da Home, login e cadastro (Opus 5.5)

| Nº | Hora | O que pedi | Resposta e arquivos | Uso |
|---|---|---|---|---|
| 5 | 13:10 | Botão "Artistas" levando a um dos três artistas com a mesma chance | Sorteio com `Math.random()` em `home.js` e `index.html` | IA escreveu |
| 6 | 14:05 | Atualizar a página com as novas imagens | `index.html`, `home.css` | IA escreveu |
| 7 | 15:06 | Novo visual do login com a mesma identidade | `login.html`, `css/acesso.css` | IA escreveu |
| 8 | 16:26 | Tirar da Home as funções da biblioteca e fazer a página de cadastro | `index.html`, CSS e `cadastro.html` | IA escreveu |

## 28/11 — Modelagem do banco e planejamento (Opus 5.5)

| Nº | Hora | O que pedi | Resposta e arquivos | Uso |
|---|---|---|---|---|
| 9 | 21:27 | Saber se o modelo atende curtidas e minutos ouvidos | Análise da relação N:N entre usuário e música | IA explicou |
| 10 | 21:39 | Pedi para não criar nada ainda; dúvidas sobre duração, data da curtida e ligações | Duração em segundos com a conta no `insert` | IA explicou |
| 11 | 21:48 | Avaliar uma tabela `artista` e os requisitos do banco | As três tabelas já atendiam os requisitos | IA explicou |
| 12 | 22:02 a 22:16 | Revisar o modelo lógico (três imagens) e as relações fracas | Ajustes de chave primária e cardinalidade na tabela fraca `curtida` | IA explicou |
| 13 | 22:18 e 22:22 | Compartilhar Trello e Figma; verificar tarefas que faltavam | Orientação sobre exportação e revisão do Trello | IA explicou |
| 14 | 22:28 | Plano até a apresentação; manter `.env`; usar MD5 | Plano de próximos passos e orientação sobre MD5 | IA explicou |
| 15 | 22:34 | Ver os protótipos e seguir o desenvolvimento | Script `db_projeto_individual.sql` | IA escreveu |

## 29/11 — Páginas logadas, MD5 e rota de músicas (Opus 5.5)

| Nº | Hora | O que pedi | Resposta e arquivos | Uso |
|---|---|---|---|---|
| 16 | 13:24 | Capas em arquivo local ou link no banco | Comparação; recomendação de arquivos locais | IA explicou |
| 17 | 13:25 | Verificar arquivos do template ainda em uso | Lista do que podia ser apagado | IA explicou |
| 18 | 13:55 | Informei que tinha excluído os arquivos; perguntei sobre os `.mwb` | O assistente entendeu como pedido e apagou imagens do template e `estilo.css`; explicou os `.mwb` | IA escreveu |
| 19 | 13:56 a 13:59 | Esclarecer o mal-entendido e saber se o CSS apagado era importante | Era o CSS do template, sem uso | IA explicou |
| 20 | 14:02 | Próximo passo | API de músicas e curtidas | IA explicou |
| 21 | 15:15 | Fazer primeiro as páginas, depois as rotas | `biblioteca.html`, `css/area.css`, `login.html`, `CLAUDE.md` | IA escreveu |
| 22 | 15:45 | Discutir ideias para a dashboard, sem construir | Proposta: dados do usuário e dados gerais | IA explicou |
| 23 | 15:52 | Construir a dashboard: gráficos gerais e KPIs individuais | `dashboard.html` com dados temporários, `area.css` | IA escreveu |
| 24 | 17:10 | Manter a rosca e tirar a KPI de porcentagem | `dashboard.html`, `area.css` | IA escreveu |
| 25 | 17:16 | Direcionamento para implementar o MD5 (mudança pré-aprovada) | Alterei `usuarioModel.js` no cadastro e no login | IA sugeriu |
| 26 | 17:18 a 17:20 | Validar o model com MD5; dúvida sobre o `index.js` e usuários antigos | Model correto; senhas antigas precisavam ser recadastradas | IA explicou |
| 27 | 17:22 | A mensagem de sucesso do cadastro sumiu | Diagnóstico: erro da API aparecia só no console | IA explicou |
| 28 | 17:40 | Ver a senha original no Workbench | MD5 é hash e não pode ser revertido | IA explicou |
| 29 | 17:40 e 17:42 | Próximo passo; pedi que escrevesse a rota de músicas | `app.js`, rota, controller e model de músicas, `fetch` na biblioteca | IA escreveu |
| 30 | 17:53 | Roteiro das curtidas | Rotas, dados recebidos e comandos SQL | IA sugeriu |
| 31 | 18:03 | Validar o que eu já tinha feito das curtidas | Erros apontados na rota e no controller; faltava a model | IA explicou |
| 32 | 18:16 e 18:24 | Usar links do Spotify como capas | Busca do endereço da imagem a partir do link do álbum | IA explicou |
| 33 | 18:27 e 18:37 | Atualizar as capas no script, com o `update` | `db_projeto_individual.sql` | IA escreveu |
| 34 | 19:31 | Analisar o estado das curtidas | Model não gravava; `exibirMusicas()` fora do `.then` | IA explicou |

## 29/11 — Curtidas (Sonnet 5.5)

| Nº | Hora | O que pedi | Resposta e arquivos | Uso |
|---|---|---|---|---|
| 35 | 15:38 | Conferir a função do coração que reconstruí com `if` | Funcionava corretamente | IA explicou |
| 36 | 17:27 | Para que servia a `div_erros_login` no cadastro | Sem uso no cadastro; usada no login | IA explicou |
| 37 | 19:44 | Usar o resultado do `select count` em um `if` (problema com promise) | Uso do `.then` no controller; funções `verificarSeCurtiu`, `curtir` e `descurtir` | IA sugeriu |
| 38 | 20:11 | O coração não ficava ativo após recarregar | Faltava ler as curtidas do banco | IA sugeriu |
| 39 | 20:13 | Perguntei se um `join` na listagem não seria mais fácil | `left join` em `musicaModel.js`, com controller, rota e front | IA sugeriu |
| 40 | 20:23 | Explicar a linha `musica.curtiu != null` | Explicação do `NULL` no `left join` | IA explicou |
| 41 | 20:28 | Erro `idUsuario is not defined` | Faltava passar o id no controller e na model | IA sugeriu |
| 42 | 20:32 | Passar o id pela URL é a melhor forma? | Segue o padrão do projeto; limitações de segurança | IA explicou |

## 29/11 — Dashboard: consultas e KPIs (Sonnet 5.5)

| Nº | Hora | O que pedi | Resposta e arquivos | Uso |
|---|---|---|---|---|
| 43 | 20:57 | Validar a listagem e indicar o próximo passo | Proposta de rota para as KPIs (depois substituída por três consultas) | IA sugeriu |
| 44 | 21:17 | Colocar as consultas das models no script do banco | `db_projeto_individual.sql` | IA escreveu |
| 45 | 22:22 | Conferir meu `select` de minutos ouvidos | Ajustes: `ifnull`, apelido da coluna e unidade | IA sugeriu |
| 46 | 22:24 | Converter segundos no JavaScript ou no `select` | Conversão no JavaScript com `Number` e `Math.round` | IA explicou |
| 47 | 22:30 | Conferir meu `select` de faixas curtidas | Condição do `join` estava errada | IA sugeriu |
| 48 | 22:37 | Ajuda no `select` do artista favorito | `group by`, `order by` e `limit` | IA sugeriu |
| 49 | 22:42 | Seguir o desenvolvimento | Código do back-end das KPIs | IA sugeriu |
| 50 | 22:45 | Seguir o passo a passo padrão de criação | `app.js` e rota `dashboard.js` na ordem do material | IA sugeriu |
| 51 | 22:55 | Ajuda no controller | `dashboardController.js` | IA sugeriu |
| 52 | 23:04 | Validar meu back-end e orientar o front | Correções na rota e no controller; três funções com `fetch` | IA sugeriu |

## 29/11 e 30/11 — Dashboard: gráficos (Sonnet 5.5)

| Nº | Hora | O que pedi | Resposta e arquivos | Uso |
|---|---|---|---|---|
| 53 | 29/11 23:30 | Orientação no `select` dos gráficos, a partir da minha tentativa | Nome da tabela e uso de `group by` | IA sugeriu |
| 54 | 29/11 23:34 | Conferir o `select` da rosca e quantas linhas esperar | Ordem das tabelas no `left join` | IA sugeriu |
| 55 | 29/11 23:37 | Verificar se um `select` atendia aos dois gráficos | Agrupamento por música | IA sugeriu |
| 56 | 29/11 23:45 | Validar minhas rotas e indicar o próximo passo | Funções dos gráficos no controller | IA sugeriu |
| 57 | 30/11 00:00 | Validar o que foi feito | Teste das rotas no banco local; consultas dos gráficos corrigidas na model | IA sugeriu |
| 58 | 30/11 00:19 | Validar a dashboard, atualizar o script com todas as models e criar dados fictícios | `db_projeto_individual.sql` com consultas, 7 usuários e 22 curtidas fictícias; sugestão de cores por artista | IA escreveu |
| 59 | 30/11 00:38 | Gerar o diário de prompts completo | `DIARIO_DE_PROMPTS.md` | IA escreveu |

---

## Arquivos que a IA escreveu ou alterou diretamente

| Arquivo | Itens do diário |
|---|---|
| `CLAUDE.md` | 1, 2, 21 |
| `public/index.html`, `public/css/home.css`, `public/js/home.js` | 3 a 6, 8 |
| `public/login.html`, `public/css/acesso.css` | 7, 21 |
| `public/cadastro.html` | 8 |
| `public/biblioteca.html` | 21, 29 |
| `public/dashboard.html`, `public/css/area.css` | 21, 23, 24 |
| `app.js`, rota, controller e model de músicas | 29 |
| `src/database/db_projeto_individual.sql` | 15, 33, 44, 58 |
| `DIARIO_DE_PROMPTS.md` | 59 |

Vários desses arquivos foram modificados por mim depois. No item 18, o assistente também apagou arquivos do template.

## Recursos fora do material de apoio

| Recurso | Situação |
|---|---|
| Senha com `MD5()` no MySQL | Mudança pré-aprovada; aplicada por mim (item 25) |

## Evolução no Git

| Data e hora | Commit |
|---|---|
| 15/10 12:39 | Initial commit |
| 15/11 02:13 | Organização inicial do repositório |
| 15/11 14:25 | Construindo função de cadastro |
| 15/11 14:25 | Iniciação do banco de dados do projeto |
| 15/11 14:45 | Implementação de funcionalidade na página de login |
| 25/11 00:15 | Corrigindo arquivos do projeto |
| 25/11 00:15 | Atualizando home: artistas principais |
| 26/11 15:07 | Inserindo capas dos álbuns na página inicial |
| 28/11 21:14 | Atualização e limpeza da página home |
| 28/11 21:24 | Estilização das páginas de login e cadastro |
| 29/11 13:52 | Retirando loading das telas de login e cadastro |
| 29/11 13:52 | Atualizando .env para hospedagem na VM |
| 29/11 14:01 | Removendo arquivos remanescentes aquatech |
| 29/11 14:01 | Subindo modelagem e banco de dados final |
| 29/11 15:44 | Página da biblioteca com redirecionamento da página de login |
| 29/11 17:13 | Adicionando página da biblioteca |
| 29/11 17:13 | Adicionando página da dashboard |
| 29/11 17:13 | Atualizando textos e botão da home |
| 29/11 17:13 | Estilização das páginas |
| 29/11 17:32 | Adicionando encriptação MD5 sistema |
| 29/11 17:54 | Adicionando rota de listagem das músicas |
| 29/11 17:54 | Adicionando e padronizando mensaagens de redirecionamento/erro |
| 29/11 21:00 | Adicionando curtidas e listagem das músicas curtidas/não curtidas utilizando left join com API |
| 29/11 22:40 | Correção na função da página biblioteca |
| 29/11 22:42 | Adicionando consultas das KPIs |
| 29/11 23:41 | Adicionando rotas das KPIs na dashboard |
| 30/11 00:29 | Implementando funcionalidades com API aos gráficos de músicas e artistas mais ouvidos |
| 30/11 00:29 | Atualizando banco de dados com todas as consultas do projeto |
