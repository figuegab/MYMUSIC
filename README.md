<div align="center">

<img src="docs/imagens/banner.png" alt="My Music: suas músicas, novas conexões" width="100%">

<br><br>

![HTML5](https://img.shields.io/badge/HTML5-0b0b0b?style=for-the-badge&logo=html5&logoColor=ff4a55)
![CSS3](https://img.shields.io/badge/CSS3-0b0b0b?style=for-the-badge&logo=css&logoColor=ff4a55)
![JavaScript](https://img.shields.io/badge/JavaScript-0b0b0b?style=for-the-badge&logo=javascript&logoColor=ff4a55)
![Node.js](https://img.shields.io/badge/Node.js-0b0b0b?style=for-the-badge&logo=nodedotjs&logoColor=ff4a55)
![Express](https://img.shields.io/badge/Express-0b0b0b?style=for-the-badge&logo=express&logoColor=ff4a55)
![MySQL](https://img.shields.io/badge/MySQL-0b0b0b?style=for-the-badge&logo=mysql&logoColor=ff4a55)
![Chart.js](https://img.shields.io/badge/Chart.js-0b0b0b?style=for-the-badge&logo=chartdotjs&logoColor=ff4a55)

**[Sobre](#01--sobre-o-projeto)** · **[Conexão](#02--minha-conexão-com-a-música)** · **[Telas](#03--o-site)** · **[Arquitetura](#04--arquitetura)** · **[Banco](#05--banco-de-dados)** · **[Como rodar](#06--como-rodar)** · **[IA](#07--uso-de-ia)**

</div>

---

## 01 / Sobre o projeto

O **My Music** é um espaço para compartilhar músicas e conhecer meus artistas favoritos. Quem cria uma conta pode curtir faixas, adicionar músicas à biblioteca e acompanhar seus números em uma dashboard.

É o meu **Projeto Individual** do 1º semestre na **SPTech (2026.2)**, feito sobre o template web-data-viz.

| Tela | O que tem |
|---|---|
| **Início** | Três artistas, cada um com sua identidade visual, e a minha história com a música. O botão "Artistas" sorteia um deles |
| **Cadastro** | Validação em JavaScript dos campos, do e-mail e da senha (8 caracteres, 1 especial e confirmação) |
| **Login** | Autenticação no banco e sessão do usuário com `sessionStorage` |
| **Biblioteca** | Faixas vindas do banco, com capa, álbum, duração, o botão de curtir e o play, que abre a pesquisa da faixa no Spotify |
| **Dashboard** | Minutos ouvidos, faixas curtidas, artista favorito e gráficos de todos os usuários |
| **Adicionar música** | Formulário com título, artista, álbum, duração e link da capa, validado em JavaScript. A duração é convertida para segundos |

---

## 02 / Minha conexão com a música

> A música negra chegou até mim pela minha mãe.

Mulher negra, filha de um homem negro, crescida em comunidade e professora, ela sempre esteve envolvida nas pautas raciais. Foi ela quem me apresentou, desde pequeno, ao samba, ao reggae, à MPB e, principalmente, ao rap.

Hoje essa cultura vibra nos meus ouvidos todos os dias. Os três artistas do site são formas diferentes dessa mesma raiz:

| Artista | Gêneros | Referência |
|---|---|---|
| **Playboi Carti** | Trap / Rage / Experimentação | *Die Lit* (2018) |
| **Michael Jackson** | Pop / Soul / Disco | *Off the Wall* (1979) |
| **Bob Marley** | Reggae / Mensagem / Resistência | *Legend* (1984) |

Este projeto também faz parte da minha trajetória na SPTech. Recomeçar do zero em uma nova faculdade não foi simples, e nesse caminho perdi o Hulk, meu cachorro, que me mostrou o peso da responsabilidade de me desenvolver. Minha gratidão vai para a minha mãe, para a minha família e para ele.

---

## 03 / O site

### Início

![Página inicial do My Music](docs/imagens/home.png)

### Artistas

![Seção do Michael Jackson](docs/imagens/artista.png)

### Login

![Tela de login](docs/imagens/login.png)

### Adicionar música

![Tela para adicionar música](docs/imagens/adicionar.png)

### Os números da dashboard

| Indicador | Como é calculado |
|---|---|
| **Minutos ouvidos** | Soma da duração das faixas curtidas, convertida de segundos para minutos |
| **Faixas curtidas** | Contagem das curtidas do usuário |
| **Artista favorito** | Artista com mais tempo somado nas curtidas |
| **Músicas mais curtidas** | Gráfico de barras com as 12 músicas mais curtidas por todos os usuários |
| **Curtidas por artista** | Gráfico de rosca com os 6 artistas mais curtidos |

---

## 04 / Arquitetura

```mermaid
flowchart LR
    A["Navegador<br>HTML, CSS e JavaScript"] -->|"fetch"| B["Rota<br>(Express)"]
    B --> C["Controller"]
    C --> D["Model"]
    D -->|"SQL"| E[("MySQL<br>VM Linux")]
    E -->|"resultado"| D
    C -->|"resposta em JSON"| A
```

Exemplo do clique no coração: a página envia a música e o usuário, o controller verifica se a curtida já existe e então o model insere ou apaga o registro. Depois, a lista é buscada de novo.

Ao adicionar uma música, a página valida os campos e calcula `minutos * 60 + segundos`, o controller confere se os dados chegaram e o model faz o `insert`.

### Rotas da API

| Método | Rota | O que faz |
|:-:|---|---|
| POST | `/usuarios/cadastrar` | Cria uma conta |
| POST | `/usuarios/autenticar` | Faz o login |
| GET | `/musica/listar/:idUsuario` | Lista as músicas e marca as curtidas |
| POST | `/musica/cadastrar` | Adiciona uma música |
| POST | `/curtidas/curtir` | Curte ou descurte uma música |
| GET | `/dashboard/minutos/:idUsuario` | Tempo total das curtidas |
| GET | `/dashboard/curtidas/:idUsuario` | Total de curtidas |
| GET | `/dashboard/favorito/:idUsuario` | Artista favorito |
| GET | `/dashboard/graficoMusicas` | Curtidas por música |
| GET | `/dashboard/graficoArtistas` | Curtidas por artista |

### Estrutura de pastas

```
├── app.js              # servidor e registro das rotas
├── public/             # páginas, CSS, JavaScript e imagens
├── src/
│   ├── routes/         # endereços da API
│   ├── controllers/    # validação e resposta
│   ├── models/         # comandos SQL
│   └── database/       # conexão, script, consultas e modelagem
└── docs/               # diário de prompts e imagens
```

---

## 05 / Banco de dados

Um usuário curte várias músicas, e uma música recebe curtidas de vários usuários. A tabela `curtida` resolve essa relação **N:N**, e a chave primária composta impede curtidas repetidas.

```mermaid
erDiagram
    usuario ||--o{ curtida : faz
    musica ||--o{ curtida : recebe
    usuario {
        int id PK
        varchar nome
        varchar email
        varchar senha
    }
    musica {
        int idMusica PK
        varchar titulo
        varchar artista
        varchar album
        int duracao
        varchar capa
    }
    curtida {
        int fkUsuario PK, FK
        int fkMusica PK, FK
        datetime dtCurtida
    }
```

---

## 06 / Como rodar

**Você precisa de:** Node.js e MySQL.

1. Clone o repositório e instale as dependências:
   ```bash
   git clone https://github.com/figuegab/projeto-individual-2026.git
   cd projeto-individual-2026
   npm install
   ```
2. Execute o script [`db_projeto_individual.sql`](src/database/db_projeto_individual.sql) no MySQL.
3. Preencha o `.env` com as variáveis:
   ```
   AMBIENTE_PROCESSO, DB_HOST, DB_DATABASE, DB_USER, DB_PASSWORD, DB_PORT, APP_PORT, APP_HOST
   ```
   Use `AMBIENTE_PROCESSO=producao`, o mesmo ambiente definido no início do [`app.js`](app.js).
4. Inicie o servidor:
   ```bash
   npm start
   ```
5. Acesse o endereço mostrado no terminal.

---

## 07 / Uso de IA

Usei o **Claude Code** (Claude Opus 5.5 e Claude Sonnet 5.5) como apoio:

- **Para explicar:** dúvidas, modelagem, erros e planejamento.
- **Para sugerir e orientar:** código que eu escrevi ou apliquei, como nas curtidas, na dashboard e no controller, na rota e no JavaScript de adicionar música.
- **Para escrever trechos:** páginas e estilos, listagem das músicas, model e tela de adicionar música, script do banco, ajustes de identidade visual e documentação, incluindo este README.

O registro está no [Diário de Prompts](docs/DIARIO_DE_PROMPTS.md).

---

<div align="center">

**Projeto Individual SPTech 2026.2** · feito por [figuegab](https://github.com/figuegab)

</div>
