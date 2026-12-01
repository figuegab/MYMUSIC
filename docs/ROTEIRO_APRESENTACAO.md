# Roteiro da apresentação — My Music

**Duração planejada:** 9min45 (limite de 10min). Depois há 10 minutos de perguntas.
Preencha os [colchetes] e troque as frases pelas suas palavras.

## Antes de entrar

- [ ] Servidor rodando e banco ligado (VM), com `app.js` em `producao`
- [ ] Banco com músicas e curtidas, para os gráficos aparecerem, e sem músicas de teste
- [ ] Uma conta pronta com curtidas e um e-mail novo para o cadastro ao vivo
- [ ] Uma música separada para adicionar ao vivo, com o link da capa copiado
- [ ] Abas abertas: slides, Home, Spotify, Trello, GitHub
- [ ] VS Code aberto em `biblioteca.html`, `adicionar.html`, `dashboard.html` e nos arquivos de rota, controller e model de música e curtidas
- [ ] MySQL Workbench aberto com o modelo lógico e o script
- [ ] Internet testada (fontes, capas, gráficos e Spotify vêm de fora)
- [ ] Cópia no pendrive e capturas de tela do site como reserva

## Parte 1 — Slides: eu e o tema (0:00 a 2:50)

**Slide 1 — Capa (0:00–0:20)**
"Bom dia/boa tarde, professores. Eu sou [Gabriel] e este é o My Music, um espaço para compartilhar músicas e criar conexões."

**Slide 2 — Quem sou (0:20–0:40)**
"Tenho [21 anos], estudo [Análise e Desenvolvimento de Sistemas] na SPTech e [eu amo música]."

**Slide 3 — Linha da vida (0:40–1:20)**
"Esse interesse começou cedo, com a minha mãe, a Fabiana: professora, mulher negra, filha de um homem negro baiano e de uma mulher pernambucana, crescida em comunidade. Com ela cresci ouvindo samba, reggae, MPB, pagode, rock e, principalmente, o **RAP**, nas faxinas de fim de semana e nas viagens de carro para o interior. Ela também me levou várias vezes a shows, e nesta foto estamos eu e ela com o Rashid. Foi pela música que ela me transmitiu valores como resistência e consciência social."

**Slide 4 — Minha conexão (1:20–1:45)**
"Hoje a música está no meu dia a dia: [seja enquanto faço alguma tarefa, enquanto me desloco ou apenas ouvindo por ouvir]. Escolhi três artistas: a expressão do Playboi Carti, o movimento do Michael Jackson e a mensagem do Bob Marley. São diferentes e de épocas distintas, mas têm a mesma raiz: a música negra. Por isso escolhi este tema."

**Slide 5 — Valores (1:45–2:10)**
"Quatro valores meus aparecem aqui. Identidade, nas raízes que a música me apresentou. Família, porque foi por ela que tudo chegou. Resistência, presente nas canções que atravessam gerações. E responsabilidade, que aprendi a levar a sério no meu desenvolvimento."

**Slide 6 — ODS da ONU (2:10–2:30)**
"O projeto se conecta a dois Objetivos de Desenvolvimento Sustentável da ONU. O ODS 4, Educação de qualidade, que inclui valorizar a diversidade cultural, algo que aprendi com a minha mãe, professora. E o ODS 10, Redução das desigualdades: o site dá espaço e visibilidade à música negra."

**Slide 7 — O projeto (2:30–2:50)**
"O site tem uma Home com os artistas, cadastro e login, uma biblioteca para conhecer e curtir faixas, uma página para adicionar músicas e uma dashboard com indicadores."

## Parte 2 — Demonstração do site (2:50 a 5:50)

**Slide 8 — Dá o play (2:50–2:55)**
"Agora vamos ver funcionando."

**Home (2:55–3:25)**
- Ação: rolar pelas seções e clicar duas vezes em "Artistas".
- Fala: "Cada artista tem sua própria identidade, com cores e fontes. O botão Artistas sorteia uma das três seções, com um vetor de três nomes e o `Math.random`. No final estão a minha conexão com a música e uma homenagem ao Hulk."

**Cadastro (3:25–3:55)**
- Ação: tentar uma senha sem caractere especial e depois corrigir.
- Fala: "Antes de enviar, o JavaScript valida os campos, o e-mail, o tamanho da senha, o caractere especial e a confirmação. Um `for` percorre a senha letra por letra. No banco, a senha é gravada com MD5."

**Login (3:55–4:05)**
- Ação: entrar com a conta pronta.
- Fala: "O `sessionStorage` guarda o usuário, e é esse ID que liga cada curtida a quem curtiu."

**Biblioteca (4:05–4:40)**
- Ação: curtir uma faixa, mostrar o coração marcado e clicar no ▶ de uma música.
- Fala: "A lista vem do banco e é montada com um `for`. Aqui também estão músicas que ouvi com a minha mãe. No coração, a API verifica se a curtida existe: se não existe, insere; se existe, apaga. O play abre a pesquisa da faixa no Spotify, com um link montado a partir do título e do artista."

**Adicionar música (4:40–5:15)**
- Ação: preencher o formulário, adicionar e mostrar a música no fim da biblioteca.
- Fala: "Um ponto importante: quem usa o site também amplia o acervo. A página valida os campos e a duração, converte minutos e segundos para segundos e envia para a API, que grava no banco."

**Dashboard (5:15–5:50)**
- Ação: apontar os três indicadores e os dois gráficos.
- Fala: "No topo estão os meus dados: minutos ouvidos, que é a soma da duração das faixas curtidas, o total de curtidas e o artista favorito, com mais tempo nas minhas curtidas. Embaixo estão os dados de todos: as 12 músicas e os 6 artistas mais curtidos."

## Parte 3 — Slides: a parte técnica (5:50 a 8:20)

**Slide 9 — Arquitetura (5:50–6:25)**
"Acompanhando o clique no coração: a função `alternarCurtida` faz um `fetch` do tipo POST com o ID da música e o do usuário. O `app.js` direciona para a rota de curtidas, a rota chama o controller, o controller valida os dados e chama o model, e o model monta o SQL que vai para o MySQL. Com a resposta, a página busca a lista de novo e mostra o que está no banco."

**Slide 10 — Banco de dados (6:25–7:00)**
"São três tabelas: usuário, música e curtida. Um usuário curte várias músicas e uma música recebe curtidas de vários usuários. A tabela curtida resolve essa relação N para N, com chave primária composta pelas duas chaves estrangeiras, o que impede curtida repetida, e guarda a data. Destaco o `left join`, que traz todas as músicas, com `NULL` nas que a pessoa não curtiu."

**Slide 11 — Lógica e matemática (7:00–7:35)**
"A duração é guardada em segundos. Ao adicionar uma música, multiplico os minutos por 60 e somo os segundos. Para mostrar na tela, faço o caminho inverso: 193 divididos por 60, arredondando para baixo, dão 3, e o resto são 13 segundos. Nos minutos ouvidos, o banco soma os segundos e o JavaScript divide por 60 e arredonda."

**Slide 12 — Planejamento (7:35–7:55)**
"Organizei as tarefas no Trello, registrei a evolução com commits no GitHub, documentei o projeto e deixei o banco em uma VM Linux, separado da aplicação."

**Slide 13 — IA (7:55–8:20)**
"Usei o Claude Code de três formas. Para explicar dúvidas e erros. Para sugerir e orientar código que escrevi ou apliquei, como nas curtidas, na dashboard e ao adicionar músicas. E para escrever trechos, como páginas e estilos, a listagem das músicas, o script do banco e a documentação. Tudo está no Diário de Prompts."

## Parte 4 — Encerramento (8:20 a 9:45)

**Slide 14 — Desafio e superação (8:20–8:55)**
"O meu maior desafio veio de fora do código. Voltar à SPTech depois de um ano significou deixar um semestre recém-concluído em outra faculdade e um estágio em TI. Quando hesitei, minha mãe me garantiu apoio. Nesse caminho perdi o Hulk, meu companheiro por 7 anos, que me ensinou sobre responsabilidade e gratidão. Minha superação é chegar até aqui sem desistir, com a página, a API e o banco de dados conversando e o projeto concluído."

**Slide 15 — Gratidão (8:55–9:20)**
"Minha gratidão vai, antes de tudo, para a minha mãe: sem ela este projeto não existiria. E também para o meu pai, minha madrasta, minha vó, minha irmã, meu cunhado, primos, tios, amigos e professores. E para a Paçoca e o Hulk, que levo sempre comigo."

**Slide 16 — Conclusão (9:20–9:45)**
"O My Music é um tributo à cultura negra e à minha mãe, unindo a minha história com o que aprendi neste semestre. Obrigado. Estou à disposição para perguntas."

## Perguntas prováveis da banca

| Pergunta | Resposta curta |
|---|---|
| Por que os ODS 4 e 10? | O 4 inclui, na meta 4.7, valorizar a diversidade cultural; o 10 trata, na meta 10.2, da inclusão de todos, independentemente de raça. O site contribui dando visibilidade à música negra. |
| Por que `curtida` tem chave composta? | O par usuário e música não pode se repetir. |
| Por que `left join` na biblioteca? | Para listar também as músicas sem curtida. |
| Por que o filtro do usuário fica no `on`? | No `where`, as músicas não curtidas sumiriam. |
| Para que serve o `.then`? | Executa o código depois que a resposta chega. |
| O que o controller faz? | Lê os dados, valida, chama o model e responde. |
| Qual a diferença entre as rotas de listar e cadastrar música? | Listar usa GET e recebe o id pela URL (`req.params`); cadastrar usa POST e recebe os dados no corpo (`req.body`). |
| Por que `Number(segundos)`? | O campo devolve texto; sem converter, o `+` junta os textos. |
| Qual a diferença entre `let` e `var`? | `let` vale no bloco `{ }`; `var` vale na função inteira. |
| Por que o apóstrofo é recusado? | Ele quebraria o SQL, que coloca os valores entre aspas simples. |
| Como o play funciona? | Dentro do `for`, cada linha monta um link de pesquisa do Spotify com o título e o artista. |
| O que é `group by`? | Junta as linhas para contar ou somar por grupo. |
| Minutos ouvidos é tempo real de escuta? | Não. É a soma da duração das faixas curtidas. |
| Dá para recuperar a senha do MD5? | O MD5 é um hash, não há função para revertê-lo. Ele é considerado fraco para senhas em sistemas reais. |
| Para que serve o `.env`? | Guarda a configuração do banco; o `app.js` está em `producao`, que usa esse arquivo. |

## Treino de alteração ao vivo

1. Mudar o tamanho mínimo da senha (`cadastro.html`).
2. Mudar o limite de segundos ou uma mensagem de validação (`adicionar.html`).
3. Mudar o `limit` dos gráficos (`dashboardModel.js`) e reiniciar o servidor.
4. Trocar as cores dos gráficos ou o tipo `doughnut` para `pie` (`dashboard.html`).
5. Ordenar a biblioteca por título (`order by` em `musicaModel.js`).