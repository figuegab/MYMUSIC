# Roteiro da apresentação — My Music

**Duração planejada:** 9min25 (limite de 10min). Depois há 10 minutos de perguntas.
Preencha os [colchetes] e troque as frases pelas suas palavras.

## Antes de entrar

- [ ] Servidor rodando e banco ligado (VM), com `app.js` no ambiente certo
- [ ] Banco com músicas e curtidas, para os gráficos aparecerem
- [ ] Uma conta pronta com curtidas e um e-mail novo para o cadastro ao vivo
- [ ] Abas abertas: slides, Home, Trello, GitHub
- [ ] VS Code aberto em `biblioteca.html`, `curtidas.js`, `curtidasController.js`, `curtidasModel.js` e `dashboardModel.js`
- [ ] MySQL Workbench aberto com o modelo lógico e o script
- [ ] Internet testada (fontes, capas e gráficos vêm de fora)
- [ ] Cópia no pendrive e capturas de tela do site como reserva

## Parte 1 — Slides: eu e o tema (0:00 a 2:30)

**Slide 1 — Capa (0:00–0:20)**
"Bom dia/boa tarde, professores. Eu sou [nome] e este é o My Music, um espaço para compartilhar músicas e criar conexões."

**Slide 2 — Quem sou (0:20–0:40)**
"Tenho [idade], estudo [curso] na SPTech e [uma frase sobre você]. A música é a melhor forma de me apresentar."

**Slide 3 — Linha da vida (0:40–1:20)**
"Esse interesse começou cedo, com a minha mãe. Ela é uma mulher negra, filha de um homem negro, cresceu em comunidade, é professora e sempre esteve envolvida nas pautas raciais. Foi ela quem me apresentou o samba, o reggae, a MPB e, principalmente, o rap. [Conte um momento marcante, com ano ou idade.] Recentemente, vivi o recomeço em uma nova faculdade, e essa cultura seguiu comigo."

**Slide 4 — Minha conexão (1:20–1:45)**
"Hoje a música está no meu dia a dia: [quando você ouve]. Escolhi três artistas que são formas diferentes da mesma raiz: a experimentação do Playboi Carti, o movimento do Michael Jackson e a mensagem do Bob Marley. Por isso escolhi este tema."

**Slide 5 — Valores (1:45–2:10)**
"Quatro valores meus aparecem aqui. Identidade, nas raízes que a música me apresentou. Família, porque foi por ela que tudo chegou. Resistência, presente nas canções que atravessam gerações. E responsabilidade, que aprendi a levar a sério no meu desenvolvimento."

**Slide 6 — O projeto (2:10–2:30)**
"O site tem uma Home com os artistas, cadastro e login, uma biblioteca onde se curtem faixas e uma dashboard com indicadores."

## Parte 2 — Demonstração do site (2:30 a 5:30)

**Slide 7 — Dá o play (2:30–2:35)**
"Agora vamos ver funcionando."

**Home (2:35–3:15)**
- Ação: rolar pelas três seções e clicar duas vezes em "Artistas".
- Fala: "Cada artista tem sua própria identidade, com cores e fontes. O botão Artistas sorteia uma das três seções: um vetor com três nomes e o `Math.random`, com a mesma chance para cada. No final está a minha conexão com a música."

**Cadastro (3:15–3:50)**
- Ação: tentar uma senha sem caractere especial e depois corrigir.
- Fala: "Antes de enviar, o JavaScript valida os campos vazios, o e-mail, o tamanho da senha, o caractere especial e a confirmação. Para o caractere especial, um `for` percorre a senha letra por letra. No banco, a senha é gravada com MD5."

**Login (3:50–4:05)**
- Ação: entrar com a conta pronta.
- Fala: "No login, o `sessionStorage` guarda o usuário, e é com esse ID que cada curtida é associada a quem curtiu."

**Biblioteca (4:05–4:45)**
- Ação: curtir uma faixa, atualizar a página e mostrar que o coração continua marcado.
- Fala: "A lista vem do banco e é montada com um `for`. Ao clicar no coração, a API verifica se já existe a curtida: se não existe, insere; se existe, apaga. Um ponto importante: o coração continua marcado porque a informação está no banco."

**Dashboard (4:45–5:30)**
- Ação: apontar os três indicadores e os dois gráficos.
- Fala: "No topo estão os meus dados: minutos ouvidos, que é a soma da duração das faixas curtidas, o total de curtidas e o artista favorito, aquele com mais tempo nas minhas curtidas. Embaixo estão os dados de todos os usuários: curtidas por música e por artista."

## Parte 3 — Slides: a parte técnica (5:30 a 8:00)

**Slide 8 — Arquitetura (5:30–6:05)**
"Acompanhando o clique no coração: a função `alternarCurtida` faz um `fetch` do tipo POST com o ID da música e o do usuário. O `app.js` direciona para a rota de curtidas, a rota chama o controller, o controller valida os dados e chama o model, e o model monta o SQL que vai para o MySQL. Com a resposta, a página busca a lista de novo e mostra o que está no banco."

**Slide 9 — Banco de dados (6:05–6:40)**
"São três tabelas: usuário, música e curtida. Um usuário curte várias músicas e uma música recebe curtidas de vários usuários. A tabela curtida resolve essa relação N para N, com chave primária composta pelas duas chaves estrangeiras, o que impede curtida repetida, e guarda a data. Destaco o `left join`, que traz todas as músicas, com `NULL` nas que a pessoa não curtiu."

**Slide 10 — Lógica e matemática (6:40–7:15)**
"A duração é guardada em segundos. Para mostrar na tela, divido por 60 e arredondo para baixo, e o resto da divisão são os segundos: 193 segundos viram 3 minutos e 13. Nos minutos ouvidos, o banco soma os segundos e o JavaScript divide por 60 e arredonda. E o sorteio de artista usa probabilidade: uma chance em três."

**Slide 11 — Planejamento (7:15–7:35)**
"Organizei as tarefas no Trello, registrei a evolução com commits no GitHub, documentei o projeto e deixei o banco em uma VM Linux, separado da aplicação."

**Slide 12 — IA (7:35–8:00)**
"Usei o Claude Code de três formas. Para explicar dúvidas e erros. Para sugerir código que eu apliquei, como nas curtidas e na dashboard. E para escrever trechos, principalmente as páginas, a rota de músicas e o script do banco. Tudo está no Diário de Prompts."

## Parte 4 — Encerramento (8:00 a 9:25)

**Slide 13 — Desafio e superação (8:00–8:35)**
"Foi um desafio recomeçar do zero em uma nova faculdade, e nesse caminho perdi o Hulk, meu cachorro, que me mostrou o peso da responsabilidade de me desenvolver. No código, o maior desafio foi [exemplo: esperar a resposta do banco com `.then` antes de decidir entre curtir e descurtir]. Minha superação foi [o que você consegue fazer hoje]."

**Slide 14 — Gratidão (8:35–9:00)**
"Minha gratidão vai para a minha mãe, que me apresentou essas raízes, para a minha família, pelo apoio, e para o Hulk. [Uma lembrança ou agradecimento específico.]"

**Slide 15 — Conclusão (9:00–9:25)**
"O My Music une a minha história com o que aprendi neste semestre. É um espaço sobre música, e também sobre de onde eu venho. Obrigado. Estou à disposição para perguntas."

## Perguntas prováveis da banca

| Pergunta | Resposta curta |
|---|---|
| Por que `curtida` tem chave composta? | O par usuário e música não pode se repetir. |
| Por que `left join` na biblioteca? | Para listar também as músicas sem curtida. |
| Por que o filtro do usuário fica no `on`? | No `where`, as músicas não curtidas sumiriam. |
| Para que serve o `.then`? | Executa o código depois que a resposta chega. |
| O que o controller faz? | Lê os dados, valida, chama o model e responde. |
| O que é `group by`? | Junta as linhas para contar ou somar por grupo. |
| Minutos ouvidos é tempo real de escuta? | Não. É a soma da duração das faixas curtidas. |
| Dá para recuperar a senha do MD5? | O MD5 é um hash, não há função para revertê-lo. Ele é considerado fraco para senhas em sistemas reais. |
| Onde está o `.env`? | Guarda a configuração do banco; o `app.js` escolhe entre desenvolvimento e produção. |

## Treino de alteração ao vivo

1. Mudar o tamanho mínimo da senha (`cadastro.html`).
2. Trocar as cores dos gráficos ou o tipo `doughnut` para `pie` (`dashboard.html`).
3. Ordenar a biblioteca por título (`order by` em `musicaModel.js`).
4. Inserir uma música nova no banco e mostrar na biblioteca.
