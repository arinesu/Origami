![image](https://github.com/user-attachments/assets/dd55e169-cb3e-4b78-b666-63bd3092f4f6)

---
# Universidade Europeia
**IADE - Faculdade de Design, Tecnologia e Comunicação**

# Curso:
Engenharia Informática

# Elementos do Grupo:
Inês Domingos - 20231458 <br>
Reginaldo António - 20251544 <br>
Evandra Biala - 20251550 <br>
Catarina Lourenço - 20251192

**Repositório no GitHub:** https://github.com/arinesu/Origami

# Professores
**Programação de Dispositivos Móveis**
<br>João Monge

**Redes e Comunicação de Dados**
<br>Pedro Rosa

**Bases de Dados**
<br>Miguel Boavida

**Interfaces e Usabilidade**
<br>Paula Neves

**Matemática Discreta**
<br>Ricardo Manuel de Sousa

## Distribuição de Tarefas e Contribuição do Grupo

| Tarefa Principal | Inês Domingos | Reginaldo António | Evandra Biala | Catarina Lourenço | Total |
| :--- | :---: | :---: | :---: | :---: | :---: |
| Conceção, Personas e Prototipagem UI/UX (Figma) | 30% | 20% | 25% | 25% | **100%** |
| Modelação e Implementação da Base de Dados (MySQL) | 25% | 35% | 20% | 20% | **100%** |
| Desenvolvimento do Servidor e API REST (Node.js) | 30% | 30% | 20% | 20% | **100%** |
| Desenvolvimento da App Móvel (Flutter / Dart) | 35% | 25% | 20% | 20% | **100%** |
| Algoritmo de Dispersão (Matemática Discreta) | 25% | 25% | 25% | 25% | **100%** |
| Testes, Documentação, Poster e Vídeo Final | 25% | 20% | 30% | 25% | **100%** |


# Relatório - Projeto Mobile - Origami
• Origami é uma aplicação móvel concebida com o intuito de promover a saúde mental e facilitar a expressão emocional, através do fornecimento de um espaço digital anónimo, imersivo e reconfortante. O seu objetivo é mitigar o isolamento e a dificuldade em partilhar sentimentos, oferecendo um mapa interativo onde os desabafos navegam como barcos de papel, um sistema de acompanhamento diário mediado por um "Espírito Guia", e a possibilidade de descobrir e guardar barcos de papel com desabafos anónimos, deixados à deriva no mapa por utilizadores aleatórios. Sem recorrer a mensagens diretas, estes textos são lançados para o globo sem um destinatário específico, promovendo uma rede orgânica de empatia e um verdadeiro porto seguro virtual.

# Palavras-Chave
• Aplicação Móvel, saúde mental, expressão emocional, anonimato, empatia, mapa interativo, barcos de papel, acompanhamento de humor.

# Objetivos e Motivação
## **Motivação:**
Com a dependência crescente das redes sociais convencionais, que frequentemente promovem a ansiedade e a constante necessidade de validação (através de likes ou seguidores), torna-se essencial conceber alternativas digitais dedicadas à serenidade. A idealização deste projeto surge da vontade de criar um escape à hiperconexão moderna, oferecendo um espaço de pausa. Pretendemos dar resposta à urgência de um ambiente onde a vulnerabilidade seja acolhida sem julgamentos ou pressões sociais, substituindo a comunicação imediata por uma interação contemplativa e livre de atritos.

## **Objetivos:**
• Fomentar a prática da escrita terapêutica (journaling) e da autorreflexão através de uma abordagem gamificada e isenta de métricas de popularidade.
• Proporcionar um sentimento de comunidade global indireta, permitindo que os utilizadores encontrem conforto e empatia nas vivências partilhadas por outras pessoas.
• Desenvolver um mecanismo de acompanhamento emocional não intrusivo, que auxilie o utilizador a monitorizar o seu estado de espírito diariamente.
• Entregar uma experiência de utilização (UX/UI) apaziguadora, pautada pelo minimalismo visual, uso de texturas orgânicas e navegação fluida, reduzindo ao máximo a carga cognitiva.

# Público-Alvo
• Jovens e Jovens Adultos (Geração Z e Millennials) que procuram um refúgio digital face à pressão, métricas e toxicidade das redes sociais convencionais;<br>
• Indivíduos que lidam com stress, ansiedade ou isolamento, e que necessitam de um espaço seguro e totalmente anónimo para desabafar sem receio de julgamento;<br>
• Pessoas introvertidas com dificuldade em verbalizar ou expressar os seus sentimentos diretamente a amigos e familiares;<br>
• Praticantes de journaling e mindfulness interessados numa ferramenta poética e imersiva para monitorizar o seu estado de espírito diário;<br>
• Utilizadores à procura de empatia e apoio mútuo, que encontram conforto na leitura e partilha de vulnerabilidades com uma comunidade global anónima.

# Aplicações Semelhantes
1. Bottled: Aplicação que permite lançar mensagens num "mar" virtual dentro de uma garrafa. Embora partilhe uma metáfora visual semelhante à do nosso projeto, o seu foco é puramente social, funcionando através da abertura obrigatória de canais de chat direto (1-para-1) sempre que uma garrafa é guardada por outro utilizador. O seu objetivo central é a criação de amizades globais ou ligações românticas, aproximando-se da dinâmica de uma rede social de correspondência ou aplicação de encontros.
2. Slowly: Focada na troca de cartas digitais com correspondentes globais, prioriza o anonimato e uma comunicação mais intencional e lenta, afastando-se da ansiedade e do imediatismo das redes sociais tradicionais.
3. Finch (ou Wysa): Aplicações de autocuidado e saúde mental que utilizam um "guia" ou mascote virtual (como um pássaro ou um pinguim) para ajudar o utilizador a monitorizar o seu humor diário e praticar a autorreflexão.

# Guiões de Teste
## Caso de Utilização Principal: Libertação de um Desabafo no Mapa (Core)
1. O utilizador faz o login ou cria uma conta;
2. É recebido pelo seu Espírito Guia (ex: Grou, Tartaruga ou Baleia) que lhe pergunta como se sente hoje;
3. O utilizador escreve o seu desabafo ou pensamento numa caixa de texto com textura de papel;
4. Ao concluir, seleciona a emoção predominante (ex: Ansiedade, Esperança) que ficará associada como uma tag ao seu barco;
5. Clica no botão para "Lançar", e visualiza uma animação do seu texto a dobrar-se num barco de papel;
6. O ecrã transita para o mapa global, onde o utilizador vê o seu barco a juntar-se a outros barcos a flutuar no "mar".

## Casos de Utilização Secundários:
**- Descoberta e Recolha de Barcos:**
1. O utilizador encontra-se no ecrã do mapa global interativo;
2. Navega pelo mapa e seleciona um barco de papel deixado à deriva por um utilizador anónimo;
3. O barco desdobra-se, revelando o texto do desabafo e a emoção associada;
4. O utilizador sente empatia pela mensagem e seleciona a opção "Guardar no meu Porto Seguro";
5. A mensagem é adicionada à sua coleção pessoal no ecrã de Perfil para leitura futura, promovendo uma rede de apoio indireta.

**- Consulta do Histórico Pessoal (Porto Seguro):**
1. O utilizador acede ao seu menu de Perfil (identificado pelo seu Avatar e Nickname anónimo);
2. Seleciona o separador "Os Meus Barcos" para rever os desabafos que já lançou ao mar no passado;
3. Alterna para o separador "Barcos Guardados";
4. Visualiza as mensagens empáticas de outros utilizadores que colecionou, organizadas num layout estilo "alvenaria" (como pequenos post-its de papel sobrepostos).

# Descrição da solução

**1. Descrição Genérica:**

- A solução consiste na criação de uma **aplicação móvel imersiva e focada na saúde mental**, que oferece uma experiência segura e anónima de expressão emocional. Inclui funcionalidades como um **mapa global interativo** onde navegam mensagens em forma de barcos de papel, um sistema de **acompanhamento diário de humor** mediado por um "Espírito Guia", e a possibilidade de recolher e colecionar mensagens de empatia deixadas por outros utilizadores num "Porto Seguro" (perfil pessoal).

**2. Enquadramento nas Unidades Curriculares:**

- **Programação de Dispositivos Móveis:** Desenvolvimento da aplicação móvel (interface e lógica client-side) recorrendo a **Flutter e Dart**. <br>
- **Interfaces e Usabilidade:** Desenho, prototipagem e validação da experiência do utilizador (UX/UI) no **Figma**, garantindo uma navegação fluida, minimalista e a aplicação de texturas visuais (como o efeito de papel e glassmorphism).<br>
- **Redes e Comunicação de Dados:** Implementação da arquitetura de comunicação entre a aplicação móvel (frontend) e o servidor (backend), assegurando a transmissão segura e eficiente dos dados (como o envio e recolha dos barcos no mapa global).<br>
- **Bases de Dados:** Estruturação e armazenamento seguro das informações essenciais, tais como as credenciais anonimizadas dos utilizadores, o registo de humor diário e o histórico das mensagens (barcos) partilhadas e guardadas.<br>
- **Matemática Discreta:** Aplicação do **Método de Monte Carlo** para otimizar o algoritmo de distribuição dos barcos de papel no mapa global. Esta lógica garantirá que a visualização das mensagens seja dispersa, pseudoaleatória e eficiente, simulando estatisticamente o seu posicionamento e evitando sobreposição de barcos no ecrã.<br>

**3. Requisitos Técnicos:**

- **Linguagens de Programação:** Dart (Frontend) e JavaScript/TypeScript (Backend).<br>
- **Plataforma de Desenvolvimento:** Flutter.<br>
- **Design e Prototipagem:** Figma.<br>
- **Base de Dados:** MySQL (via MySQL Workbench).<br>
- **API:** Node.js.<br>

**4. Arquitetura da Solução:** 

• **Frontend:** Desenvolvimento da interface gráfica e interatividade da aplicação em Flutter, consumindo os serviços da API.<br>
• **Backend:** Utilização de Node.js para gerir a lógica de negócio, a autenticação anonimizada e a comunicação fluida entre a aplicação móvel e a base de dados.<br>
• **Base de Dados:** Utilização de MySQL para modelação e persistência dos dados (utilizadores, barcos e registos de humor).<br>

**5. Tecnologias a utilizar:** 

• **Frontend:** Flutter.<br>
• **Backend:** Node.js.<br>
• **Base de Dados:** MySQL.<br>


# Project Charter

**1. General Project Information**

- Charter Date: 19 September 2026
- Project Name: Origami
- Project Managers: <br>
Inês Domingos <br>
Reginaldo António <br>
Evandra Biala <br>
Catarina Lourenço 

- Expected Start Date: 1 October 2026
- Expected Completion Date: 11 December 2026

**2. Project Details**

- Origami is a mobile application designed to promote mental health and facilitate emotional expression by providing an anonymous, immersive, and comforting digital space. The main reason behind this project is to create an alternative to conventional social networks, mitigating isolation and the difficulty in sharing feelings. By replacing the anxiety of likes and direct messaging with a contemplative environment where users can release their thoughts as paper boats on a global map, we aim to offer a digital refuge and a true virtual safe haven.

**3. Key Requirements**

  - **Database:** MySQL for data storage, connected to the backend via REST API.
  - **UI/UX Design:** User interface designed in Figma, following a minimalist aesthetic with analog-inspired textures (crumpled paper, glassmorphism) for a relaxing experience.
  - **Mobile Programming:** Developed in Flutter using Dart, ensuring a smooth native experience.
  - **Backend Programming:** Backend developed in Node.js, with RESTful APIs to manage data and communicate securely with the database.   
  - **Platform:** Native Android app, compatible with modern Android devices.

**4. Expected Benefits**

- Improved Mental Well-being: The application offers a therapeutic space for journaling and self-reflection, helping users manage daily stress and anxiety.
- Anonymous Support Network: The ability to discover and save empathetic messages (paper boats) left by random users fosters a sense of indirect global community and mutual support without the pressure of direct communication.
- Emotional Monitoring: A non-intrusive emotional tracking mechanism, mediated by a "Spirit Guide," helps users monitor their daily mood over time.
- Reduced Cognitive Load: The minimalist and soothing UX/UI design ensures a frictionless and relaxing user experience, countering the overwhelm typical of modern social media.

**5. Estimated Costs & Resources**

- Estimated Costs: $3000
- Resources: $450

**6. Estimated Milestones**

- UI/UX Design - October 25
- Database - November 6
- Backend Programming - November 27
- Mobile Programming - December 4

**7. Project Team**

Developers:
- Inês Domingos
- Reginaldo António
- Evandra Biala
- Catarina Lourenço

**8. Overall Project Risk**

Risks:
- Due to the limited time to complete the project, there is a risk that we will not be able to implement all the desired functionalities (such as the complex map visualization).
- The unconventional approach to social interaction (no direct messaging, anonymity) might result in a learning curve for users accustomed to traditional social media, potentially compromising initial adoption.

Mitigations:
- Conduct development and brainstorming sessions to prioritize essential features (the core loop of writing and releasing a boat) and ensure better project planning.
- Collect feedback from a group of beta users during the testing phase to identify areas for improvement in the onboarding process and promote acceptance of the app's unique mechanics.

**9. Project Success Criteria**

- If all core features are working and public acceptance is favorable, indicating that the app successfully provides a relaxing and safe environment for emotional expression, we could consider expanding the platform's reach or partnering with mental health awareness initiatives to promote the app to individuals dealing with anxiety or isolation.


# WBS - Work Breakdown Structure

**1. Iniciação e Planeamento**

- 1.1. Definição do Escopo e Ideia Inicial
- 1.2. Elaboração do Project Charter e WBS
- 1.3. Criação do Plano de Trabalhos e Gráfico de Gantt
- 1.4. Definição da Arquitetura e Stack Tecnológico

**2. Levantamento de Requisitos e Modelação**

- 2.1. Definição dos Requisitos Funcionais e Não Funcionais
- 2.2. Criação dos Guiões de Teste
- 2.3. Elaboração do Modelo de Domínio (Entidades e Relações)

**3. Design e Prototipagem (UI/UX - Figma)**

- 3.1. Exploração Visual (Texturas orgânicas, glassmorphism, paleta de cores)
- 3.2. Desenho de Mockups de Alta Fidelidade
 - 3.2.1. Ecrãs de Autenticação (Login e Sign Up)
 - 3.2.2. Ecrã de Check-in de Humor (Espírito Guia)
 - 3.2.3. Ecrã Principal (Mapa Global e Barcos Interativos)
 - 3.2.4. Ecrã de Perfil (Porto Seguro / Histórico em Masonry Layout)
- 3.3. Implementação do Protótipo Interativo (Animações e ligações)

**4. Desenvolvimento Backend (Node.js, REST API, MySQL)**

- 4.1. Configuração do Servidor Node.js e Ambiente de Desenvolvimento
- 4.2. Criação e Estruturação da Base de Dados
- 4.3. Desenvolvimento da REST API
- 4.4. Implementação da Lógica de Negócio (Gestão de anonimato, lançamento e recolha de barcos)

**5. Desenvolvimento Frontend (Flutter, Dart)**

- 5.1. Configuração do Projeto Mobile
- 5.2. Implementação das Interfaces Gráficas
- 5.3. Integração do Frontend com a REST API
- 5.4. Implementação da Lógica de Navegação e Sistema de Partilha de Emoções no Mapa

**6. Testes e Controlo de Qualidade**

- 6.1. Testes de Usabilidade da Interface
- 6.2. Testes de Integração (Conexão Frontend-Backend)
- 6.3. Execução dos Guiões de Teste (Validação do Caso "Core" e Secundários)

**7. Documentação e Entregáveis Finais**

- 7.1. Redação e Submissão do Relatório do Projeto (GitHub / PDF)
- 7.2. Design do Poster da Aplicação
- 7.3. Gravação e Edição do Vídeo Promocional (1 a 2 minutos)
- 7.4. Preparação da Apresentação Final (Pitch)

# Requisitos funcionais e não funcionais

**Requisitos Funcionais**

- O sistema deve permitir o registo e a autenticação anónima de utilizadores, sem recolha de dados pessoais identificáveis.
- O sistema deve apresentar um check-in diário de humor, onde o utilizador interage com o seu "Espírito Guia" para registar o seu estado emocional.
- O sistema deve disponibilizar uma área de edição de texto para a escrita de desabafos, permitindo a associação de uma tag de emoção primária à mensagem.
- O sistema deve converter o desabafo escrito num "barco de papel" e lançá-lo visualmente num mapa global interativo.
- O sistema deve permitir ao utilizador navegar pelo mapa global, descobrindo e abrindo barcos de papel deixados à deriva por outros utilizadores aleatórios.
- O sistema deve oferecer a opção de guardar as mensagens de outros utilizadores na secção "Porto Seguro" do perfil.
- O sistema deve apresentar o histórico pessoal do utilizador (barcos lançados e barcos guardados) através de uma interface organizada em grelha assimétrica (masonry layout).

**Requisitos Não Funcionais**

- Usabilidade (UX/UI): A interface deve adotar uma estética imersiva e minimalista, utilizando um modo noturno (tons índigo), texturas orgânicas (papel amachucado) e elementos em glassmorphism para induzir relaxamento e reduzir a carga cognitiva.
- Privacidade e Proteção: A aplicação deve bloquear qualquer possibilidade de troca de mensagens diretas (chat 1-para-1) ou de identificação de autores, assegurando que o foco permanece na empatia e na saúde mental.
- Desempenho (Algoritmo de Dispersão): O carregamento do mapa global deve ser fluido, utilizando o Método de Monte Carlo na distribuição espacial dos barcos de papel, evitando a sobreposição de elementos no ecrã e garantindo tempos de resposta rápidos na REST API.
- Tecnológicos (Frontend): A aplicação móvel (cliente) deve ser desenvolvida utilizando a linguagem Dart e a framework Flutter.
- Tecnológicos (Backend e Dados): A lógica de negócio e a interligação de dados devem ser geridas por uma API REST desenvolvida em Node.js, com armazenamento persistente e seguro numa base de dados relacional MySQL.


### Modelo do Domínio

O modelo de domínio da aplicação Origami é composto pelas seguintes entidades principais e respetivas relações:

#### 1. Utilizador (User)
Representa o indivíduo que utiliza a aplicação de forma anónima.
- **Atributos:**
  - `ID_Utilizador` (Identificador único)
  - `Nickname` (Nome anónimo gerado ou escolhido)
  - `Avatar_ID` (Ícone representativo do perfil)
  - `Data_Criacao` (Data de registo na plataforma)

#### 2. Barco (Desabafo / Message)
Representa a mensagem escrita pelo utilizador e lançada no mapa global.
- **Atributos:**
  - `ID_Barco` (Identificador único)
  - `Texto` (O conteúdo do desabafo)
  - `Tag_Emocao` (Emoção principal associada, ex: Esperança, Ansiedade)
  - `Data_Lancamento` (Data e hora em que o barco foi lançado)
  - `Coordenadas` (Latitude e Longitude simuladas para posicionamento no mapa)
  - `Autor_ID` (Chave estrangeira - Referência ao Utilizador que criou)

#### 3. Registo de Humor (Check-in Diário)
Representa a interação diária do utilizador com o Espírito Guia.
- **Atributos:**
  - `ID_Registo` (Identificador único)
  - `Estado_Espirito` (O humor selecionado no dia)
  - `Data_Registo` (Data do check-in)
  - `Utilizador_ID` (Chave estrangeira - Referência ao Utilizador)

#### 4. Porto Seguro (Barcos Guardados / Saved Boats)
Entidade de associação que regista quais os barcos de outros utilizadores que um determinado utilizador decidiu guardar e colecionar.
- **Atributos:**
  - `Utilizador_ID` (Chave estrangeira - Identificador do utilizador que guardou o barco)
  - `Barco_ID` (Chave estrangeira - Identificador do barco guardado)
  - `Data_Recolha` (Data em que o barco foi adicionado ao Porto Seguro)

#### Relações Principais:
- **1 para Muitos (1:N):** Um *Utilizador* pode criar e lançar vários *Barcos*, mas cada *Barco* é criado por um único autor.
- **1 para Muitos (1:N):** Um *Utilizador* pode ter vários *Registos de Humor* ao longo do tempo (um por dia).
- **Muitos para Muitos (N:M):** Um *Utilizador* pode guardar vários *Barcos* de outras pessoas no seu "Porto Seguro", e um *Barco* deixado à deriva no mapa pode ser guardado por vários *Utilizadores* diferentes ao mesmo tempo.


# MockUps:

A aplicação utilizada foi o Figma: https://www.figma.com/design/seNrJHOzt4dWOITqPvN1X8/Origami?node-id=0-1&t=wHxSNIL6NEsNgkDa-1


# Planeamento e Calendarização Final (Gráfico de Gantt)

| Fase do Projeto | Tarefas Principais | Início | Fim |
| :--- | :--- | :--- | :--- |
| **1. Iniciação e Planeamento** | Definição da ideia, Project Charter, WBS, Requisitos e Relatório Inicial | 16 Setembro 2026 | 02 Outubro 2026 |
| **2. Design e UX/UI** | Estudo de UI, texturas (papel/glassmorphism), Mockups no Figma e Protótipo | 03 Outubro 2026 | 25 Outubro 2026 |
| **3. Arquitetura e Dados** | Modelo de domínio, configuração do MySQL e scripts (`create`, `populate`, `queries`) | 26 Outubro 2026 | 06 Novembro 2026 |
| **4. Programação (Frontend/Backend)** | Código Mobile em Flutter/Dart, Backend em Node.js e integração via API REST | 07 Novembro 2026 | 04 Dezembro 2026 |
| **5. Testes e Afinações** | Execução dos guiões de teste, correção de bugs e testes de usabilidade | 05 Dezembro 2026 | 08 Dezembro 2026 |
| **6. Entregáveis Finais** | Criação do vídeo promocional, edição do poster, memória documental e relatório final | 09 Dezembro 2026 | 11 Dezembro 2026 |


# Auto-Avaliação da Implementação

### Cumprimento face à Proposta Inicial
A arquitetura central definida na 1.ª Proposta foi integralmente concretizada: uma aplicação móvel desenvolvida em Flutter/Dart segundo o padrão MVC, comunicando via REST (JSON) com um servidor Node.js/Express ligado a uma base de dados relacional MySQL (`origami_db`), assegurando o anonimato total sem mensagens diretas nem métricas de popularidade.

### Funcionalidades Adicionadas ou Melhoradas (Além da Proposta Inicial)
* **Algoritmo de Dispersão sem Sobreposição (Monte Carlo):** No `CreateBoatScreen`, implementou-se amostragem estocástica de até 150 pontos candidatos dentro das fronteiras proporcionais do país ou zona marítima escolhida, validando a distância euclidiana mínima face aos barcos existentes para evitar colisões visuais no mapa.
* **Sistema de Arquivo Exclusivo (`arquivado`):** Adicionou-se o estado booleano `arquivado` na tabela `porto_seguro`, permitindo ocultar barcos das listas ativas (*Guardados* e *Meus Barcos*) e geri-los separadamente na aba *Arquivados*, com suporte a desarquivamento.
* **Modal de Proteção Emocional (*Grief Modal*):** Implementou-se um cartão de confirmação prévia sempre que o utilizador toca num barco, revelando a emoção antes da leitura do texto completo (respondendo diretamente às dores das personas *Alex* e *Tiago*).

### Funcionalidades Não Implementadas ou Ajustadas e Justificação
* **Ecrã Dedicado de Check-in Diário com Animação do Espírito Guia:** Embora a tabela `registos_humor` esteja modelada e povoada na base de dados e o ícone do Espírito Guia esteja presente no topo do mapa, o fluxo completo de submissão diária de humor não foi exposto num modal dedicado na interface final, de modo a priorizar a estabilidade da sincronização REST do fluxo *core* (criação, leitura, recolha e arquivo de barcos).
* **Envio de Reações ("Send Love") e Layout Masonry:** Na interface do *Porto Seguro*, optou-se por uma grelha uniforme de 2 colunas (`GridView`) dividida em 3 separadores (*Guardados*, *Meus Barcos*, *Arquivados*) em vez de uma grelha assimétrica (*masonry*), garantindo melhor legibilidade e consistência visual em ecrãs móveis de diferentes dimensões.


# Bibliografia
• Flutter Framework Documentation: https://flutter.dev/docs <br>
• Figma (UI/UX Design & Prototyping): https://www.figma.com/ <br>
• Node.js & REST API Architecture: https://nodejs.org/en/docs/ <br>
• Aplicações de Referência Analisadas: Bottled (https://play.google.com/store/apps/details?id=com.bottledapp.bottled) , Slowly (https://play.google.com/store/apps/details?id=com.slowlyapp) , Finch https://finchcare.com . <br>
• Ícones da Interface (UI Assets): Flaticon (https://www.flaticon.com/) <br>
• Texturas Visuais e Imagens de Fundo: Pinterest (https://www.pinterest.com/)

# Personas

---

*   **Nome:** Sofia
*   **Idade:** 21 a 23 anos
*   **Profissão:** Estudante universitária/trabalhadora
*   **Localização:** Portugal
*   **Status Familiar:** Solteira

**Perfil e Comportamento**

A Sofia é uma jovem que, quando tem um dia mau ou sente ansiedade, evita redes sociais como o Instagram e prefere usar aplicações de notas do telemóvel para desabafar ou o WhatsApp para falar com amigos. Devido ao medo do julgamento alheio, já apagou ou deixou de partilhar o que sentia várias vezes. Ela sente a pressão das redes sociais e valoriza muito a privacidade e a ausência de pressão social e notificações.

**Objetivos ao usar o app**

*   Fazer catarse emocional de forma livre num ambiente 100% privado e anónimo.
*   Materializar os seus medos num ambiente seguro.
*   Receber conforto real e empático em vez de métricas de popularidade vazias.

**Frustrações e Desafios**

*   O foco atual em "Likes" e validação pública nas redes e aplicações.
*   O excesso de notificações diárias.
*   Aplicações de saúde mental que exigem gamificação e manter *streaks* (foco em conquistas diárias em vez de ajuda real).

**Motivações**

*   Procura empatia real e consolo anónimo.
*   Deseja um espaço digital que não exija um compromisso diário ou validação social.

---

*   **Nome:** Alex
*   **Idade:** 21 a 23 anos
*   **Profissão:** Desempregado
*   **Localização:** Portugal
*   **Status Familiar:** Solteiro

**Perfil e Comportamento**

O Alex, de identidade não-binária, gere a sua ansiedade fugindo para plataformas de vídeos. Embora sinta pouca pressão social das redes (nível 2 em 5) e não costume apagar publicações por medo de julgamento, é um utilizador frequente de outras aplicações de saúde mental. O seu principal problema online é o choque ao lidar de forma inesperada com conteúdos sensíveis.

**Objetivos ao usar o app**

*   Navegar num ecossistema seguro e controlado focado no consumo de desabafos.
*   Tirar partido do aviso de gatilho de conteúdo ("Grief Modal") antes de interagir com barcos alheios.
*   Consolar as outras pessoas sem a necessidade de "Likes".

**Frustrações e Desafios**

*   Cruzar-se com conteúdos pesados e tristes na internet sem qualquer aviso prévio (*doomscrolling*).
*   Plataformas que o apanham desprevenido em relação ao conteúdo que consome.

**Motivações**

*   Prevenir surpresas negativas na navegação online.
*   Explorar aplicações focadas na saúde mental.

---


*   **Nome:** Tiago
*   **Idade:** 21 a 23 anos
*   **Profissão:** Trabalhador
*   **Localização:** Portugal
*   **Status Familiar:** Solteiro

**Perfil e Comportamento**

O Tiago, do género masculino, afasta-se para o YouTube num dia mau e afirma não sentir qualquer ansiedade ou pressão com as redes sociais (nível 1 em 5). Raramente deixa de publicar o que sente por medo dos outros e nunca utilizou ferramentas de meditação ou bem-estar na sua rotina. A sua posição em relação ao *doomscrolling* é igual à do Alex: não suporta ver conteúdos pesados sem estar preparado.

**Objetivos ao usar o app**

*   Empatizar de longe com o que as outras pessoas publicam, não pretendendo usar a aplicação para desabafar as suas próprias emoções.
*   Abrir barcos e distribuir ícones de conforto (como abraços) a quem precisa.
*   Tirar partido de uma interação interpessoal menos artificial do que nas redes tradicionais.

**Frustrações e Desafios**

*   Ler conteúdo pesado sem aviso ou preparação prévia.
*   Considera as interações e os "Likes" da atualidade nas redes sociais como vazios e artificiais.

**Motivações**

*   Interagir de forma genuína e atenciosa com outras pessoas sem se expor.
*   Participar ativamente no ecossistema através de pequenos gestos de suporte anónimo.


# Guiões de Utilização (User Journeys)

Os guiões da Origami dividem-se em dois fluxos complementares (o momento de catarse e o momento de empatia), desenhados especificamente para as necessidades das personas mapeadas:

**Guião A: O Fluxo de Libertação (Foco na Persona "Sofia")**
1. **Gatilho:** A utilizadora sente um pico de ansiedade devido a pressões académicas ou sociais.
2. **Ação de Criação:** Abre a Origami e, sem categorizar logo a emoção, escreve livremente tudo o que sente no formato de um barco de papel ("Write a boat").
3. **Processamento:** Associa uma emoção (ex: Ansiedade, Esperança) ao barco, determinando a sua cor no mapa.
4. **Libertação:** Lança o barco ao mar global ("Set Sail") para materializar o fecho desse sentimento e abandona a aplicação, sentindo o alívio psicológico de ter exteriorizado o peso. 
5. **Recompensa:** Mais tarde, ao regressar de forma anónima, descobre que recebeu ícones de conforto genuíno, sentindo-se compreendida sem exposição pública.

**Guião B: O Fluxo de Consumo e Apoio (Foco nas Personas "Alex" e "Tiago")**
1. **Interação:** O utilizador abre a app para observar o Oceano Global e clica num barco flutuante com uma cor correspondente a "Melancolia".
2. **Proteção (Grief Modal):** O ecrã fica turvo e surge o aviso prévio de conteúdo sensível. O utilizador reflete sobre o seu estado de espírito e aceita abrir o barco apenas se se sentir capaz de ajudar.
3. **Leitura e Empatia:** Lê o desabafo anónimo.
4. **Conforto:** Em vez de dar um "Like", envia um símbolo de conforto ("Send Love") que chega anonimamente ao autor do barco, ou decide gravar essa mensagem no seu "Porto Seguro" para ler mais tarde.

### 3. Diagrama de Classes 

O modelo conceptual foca-se nas entidades principais do sistema Origami e nas relações estabelecidas entre elas na base de dados.

**Descrição das Relações Principais:**
* **Utilizador (1) ── (N) Barcos:** Um utilizador pode criar e lançar vários barcos, mas cada barco tem apenas um autor (relação 1 para muitos).
* **Utilizador (1) ── (N) Registos de Humor:** Um utilizador pode fazer vários check-ins diários do seu estado de espírito ao longo do tempo.
* **Utilizador (N) ── (M) Barcos (Porto Seguro):** Vários utilizadores podem guardar vários barcos criados por outras pessoas. Sendo uma relação de muitos-para-muitos, esta origina a entidade associativa "Porto Seguro".

### Versão Atualizada do Diagrama de Classes

```mermaid
classDiagram
    class User {
        +int idUtilizador
        +String email
        +String nickname
        +int? avatarId
        +String? dataCriacao
        +fromJson(Map) User
        +toJson() Map
    }

    class Boat {
        +String id
        +String texto
        +String emocao
        +String data
        +Color cor
        +double top
        +double left
        +bool meuBarco
        +int? autorId
        +String? nicknameAutor
        +bool arquivado
        +fromJson(Map) Boat
        +toJson(int autorId) Map
    }

    class RegistoHumor {
        +int? idRegisto
        +String estadoEspirito
        +String dataRegisto
        +int utilizadorId
        +fromJson(Map) RegistoHumor
        +toJson() Map
    }

    class PortoSeguroData {
        +List~Boat~ guardados
        +List~Boat~ meusBarcos
        +List~Boat~ arquivados
        +fromJson(Map) PortoSeguroData
    }

    class ApiService {
        +String baseUrl
        +User? utilizadorAtual
        +registar(email, password, nickname) Future~User~
        +login(email, password) Future~User~
        +obterBarcos() Future~List~Boat~~
        +criarBarco(texto, emocao, cor, top, left) Future~Boat~
        +guardarBarco(barcoId) Future~void~
        +arquivarBarco(barcoId) Future~void~
        +obterPortoSeguro() Future~PortoSeguroData~
    }

    User "1" --> "0..*" Boat : cria (autorId)
    User "1" --> "0..*" RegistoHumor : regista
    User "1" --> "1" PortoSeguroData : possui
    PortoSeguroData "1" o-- "0..*" Boat : organiza
    ApiService ..> User : autentica
    ApiService ..> Boat : cria / lista
    ApiService ..> PortoSeguroData : gere guardados e arquivo
```

### 4. Versão Atualizada da Documentação REST

A comunicação entre a aplicação móvel (Flutter) e o servidor (Node.js/Express) é assegurada por uma API RESTful em JSON na porta `3000`.

#### 4.1. Registar Utilizador
* **Title:** Registar Utilizador
* **URL:** `/api/registo`
* **Method:** `POST`
* **URL Params:** None
* **Data Params:** `{ "email": "string", "password": "string", "nickname": "string" }`
* **Success Response:**
  * **Code:** `201 CREATED`
  * **Content:** `{ "mensagem": "Utilizador registado com sucesso!", "id_utilizador": 4 }`
* **Error Response:**
  * **Code:** `409 CONFLICT` — `{ "erro": "Este email já está registado." }`
  * **Code:** `500 INTERNAL SERVER ERROR` — `{ "erro": "Erro interno ao registar utilizador." }`
* **Sample Call:**
  ```bash
  curl -X POST http://localhost:3000/api/registo -H "Content-Type: application/json" -d '{"email":"ines@ua.pt","password":"123456","nickname":"NavegadoraInes"}'
  ```

#### 4.2. Autenticar Utilizador (Login)
* **Title:** Login de Utilizador
* **URL:** `/api/login`
* **Method:** `POST`
* **URL Params:** None
* **Data Params:** `{ "email": "string", "password": "string" }`
* **Success Response:**
  * **Code:** `200 OK`
  * **Content:** `{ "mensagem": "Login com sucesso!", "utilizador": { "id_utilizador": 1, "email": "joao.monge@ua.pt", "nickname": "NavegadorSolitario" } }`
* **Error Response:**
  * **Code:** `401 UNAUTHORIZED` — `{ "erro": "Email ou password incorretos." }`
* **Sample Call:**
  ```bash
  curl -X POST http://localhost:3000/api/login -H "Content-Type: application/json" -d '{"email":"joao.monge@ua.pt","password":"hashpass1"}'
  ```

#### 4.3. Criar / Lançar Barco
* **Title:** Lançar Novo Barco
* **URL:** `/api/barcos`
* **Method:** `POST`
* **URL Params:** None
* **Data Params:** `{ "autor_id": integer, "texto": "string", "tag_emocao": "string", "cor": "string", "posicao_top": float, "posicao_left": float }`
* **Success Response:**
  * **Code:** `201 CREATED`
  * **Content:** `{ "mensagem": "O teu barco foi lançado ao mar!", "id_barco": 5 }`
* **Error Response:**
  * **Code:** `500 INTERNAL SERVER ERROR` — `{ "erro": "Erro ao guardar o teu barco." }`
* **Sample Call:**
  ```bash
  curl -X POST http://localhost:3000/api/barcos -H "Content-Type: application/json" -d '{"autor_id":1,"texto":"Mensagem de calma","tag_emocao":"Calma","cor":"#93BCC4","posicao_top":635.0,"posicao_left":88.0}'
  ```

#### 4.4. Listar Todos os Barcos (Oceano Global)
* **Title:** Obter Barcos do Oceano
* **URL:** `/api/barcos`
* **Method:** `GET`
* **URL Params:** None
* **Data Params:** None
* **Success Response:**
  * **Code:** `200 OK`
  * **Content:** `[ { "id_barco": 1, "texto": "...", "tag_emocao": "Esperança", "cor": "amarelo", "posicao_top": 150.5, "posicao_left": 200.0, "autor_id": 1, "nickname": "NavegadorSolitario" } ]`
* **Error Response:**
  * **Code:** `500 INTERNAL SERVER ERROR` — `{ "erro": "Erro ao carregar o oceano." }`
* **Sample Call:**
  ```bash
  curl -X GET http://localhost:3000/api/barcos
  ```

#### 4.5. Obter Barco por ID
* **Title:** Obter Detalhes de um Barco
* **URL:** `/api/barcos/:id`
* **Method:** `GET`
* **URL Params:** `Required: id=[integer]`
* **Data Params:** None
* **Success Response:**
  * **Code:** `200 OK`
  * **Content:** `{ "id_barco": 1, "texto": "...", "tag_emocao": "Esperança", "nickname": "NavegadorSolitario" }`
* **Error Response:**
  * **Code:** `404 NOT FOUND` — `{ "erro": "Barco não encontrado." }`
* **Sample Call:**
  ```bash
  curl -X GET http://localhost:3000/api/barcos/1
  ```

#### 4.6. Obter Barcos por Utilizador
* **Title:** Obter Barcos Criados por um Utilizador
* **URL:** `/api/barcos/utilizador/:utilizador_id`
* **Method:** `GET`
* **URL Params:** `Required: utilizador_id=[integer]`
* **Data Params:** None
* **Success Response:**
  * **Code:** `200 OK`
  * **Content:** `[ { "id_barco": 1, "texto": "...", "autor_id": 1, "nickname": "NavegadorSolitario" } ]`
* **Error Response:**
  * **Code:** `500 INTERNAL SERVER ERROR` — `{ "erro": "Erro interno ao procurar os barcos do utilizador." }`
* **Sample Call:**
  ```bash
  curl -X GET http://localhost:3000/api/barcos/utilizador/1
  ```

#### 4.7. Guardar Barco no Porto Seguro
* **Title:** Guardar Barco nos Favoritos
* **URL:** `/api/barcos/guardar`
* **Method:** `POST`
* **URL Params:** None
* **Data Params:** `{ "utilizador_id": integer, "barco_id": integer }`
* **Success Response:**
  * **Code:** `200 OK`
  * **Content:** `{ "mensagem": "Barco guardado com sucesso!" }`
* **Error Response:**
  * **Code:** `500 INTERNAL SERVER ERROR` — `{ "erro": "Erro ao guardar barco no Porto Seguro." }`
* **Sample Call:**
  ```bash
  curl -X POST http://localhost:3000/api/barcos/guardar -H "Content-Type: application/json" -d '{"utilizador_id":1,"barco_id":3}'
  ```

#### 4.8. Arquivar Barco
* **Title:** Arquivar Barco
* **URL:** `/api/barcos/arquivar`
* **Method:** `PUT`
* **URL Params:** None
* **Data Params:** `{ "utilizador_id": integer, "barco_id": integer }`
* **Success Response:**
  * **Code:** `200 OK`
  * **Content:** `{ "mensagem": "Barco movido para os Arquivados!" }`
* **Error Response:**
  * **Code:** `500 INTERNAL SERVER ERROR` — `{ "erro": "Erro ao arquivar barco." }`
* **Sample Call:**
  ```bash
  curl -X PUT http://localhost:3000/api/barcos/arquivar -H "Content-Type: application/json" -d '{"utilizador_id":1,"barco_id":2}'
  ```

#### 4.9. Consultar Porto Seguro do Utilizador
* **Title:** Obter Barcos Guardados, Próprios e Arquivados
* **URL:** `/api/porto-seguro/:utilizador_id`
* **Method:** `GET`
* **URL Params:** `Required: utilizador_id=[integer]`
* **Data Params:** None
* **Success Response:**
  * **Code:** `200 OK`
  * **Content:** `{ "guardados": [...], "meus_barcos": [...], "arquivados": [...] }`
* **Error Response:**
  * **Code:** `500 INTERNAL SERVER ERROR` — `{ "erro": "Erro ao carregar o Porto Seguro." }`
* **Sample Call:**
  ```bash
  curl -X GET http://localhost:3000/api/porto-seguro/1
  ```
  ### Manual do Utilizador

1. **Autenticação e Registo:** Ao abrir a aplicação, o utilizador inicia sessão (*Set Sail*) com email e password ou cria uma conta anónima (*Sign Up*) definindo um *Nickname* de navegador.
   * <img width="402" height="874" alt="login" src="https://github.com/user-attachments/assets/58b2dd1b-acac-4ee4-8216-c7712c5560b9" />
   * <img width="402" height="874" alt="sign up" src="https://github.com/user-attachments/assets/c785de29-e387-4e4f-9011-86f4f27df93e" />
2. **Exploração do Oceano:** No separador *Oceano*, o utilizador visualiza os barcos espalhados pelo mapa da Europa, diferenciados pela cor da emoção. Ao tocar num país, surge uma barra inferior que permite lançar um barco diretamente para essa região.
   * <img width="402" height="874" alt="home (map) (1)" src="https://github.com/user-attachments/assets/e77e9e46-4405-4050-aefe-5f37c830e6da" />
3. **Aviso de Conteúdo e Leitura:** Ao tocar num barco, surge o diálogo de consentimento (*"This boat carries a message of \<Emotion\>, do you want to read it?"*). Ao escolher **Open Boat**, abre-se a mensagem completa com as opções **Guardar** e **Arquivar**.
   * <img width="402" height="874" alt="grief message warning" src="https://github.com/user-attachments/assets/396a2b32-c4f1-4b07-96da-f3b2d3179dd5" />
   * <img width="402" height="874" alt="example of a grief boat" src="https://github.com/user-attachments/assets/d71dfb9f-5964-49ee-8a79-123f2f1f218b" />
4. **Criação e Lançamento de um Barco:** Ao tocar no botão central **Criar Barco**, o utilizador escreve o desabafo (*Fold*), escolhe uma das 9 emoções (*Pick a Path*) e seleciona um destino fixo (*Chart a Course*) ou aleatório em mar aberto (*Let It Drift*), vendo o barco zarpar (*Set Sail*).
   * <img width="402" height="874" alt="write a new boat (2)" src="https://github.com/user-attachments/assets/6fc706ab-0a56-4d43-971c-5d458fe78c58" />
   * <img width="402" height="874" alt="set the tone (2)" src="https://github.com/user-attachments/assets/938a4b92-7c5d-4f6b-969d-b4da5783b09e" />
   * <img width="402" height="874" alt="choose the destination (2)" src="https://github.com/user-attachments/assets/13a6a3aa-9617-4bb8-967d-9b43dce245ca" />
   * <img width="402" height="874" alt="select a country (1)" src="https://github.com/user-attachments/assets/220d8050-3cea-426e-a02e-dc9746a1ebe2" />
   * <img width="402" height="874" alt="set sail (2)" src="https://github.com/user-attachments/assets/df68ddf1-8e0b-4e8f-b91c-4ed63152ecde" />
5. **Gestão no Porto Seguro:** No separador *Porto Seguro*, o utilizador alterna entre **Guardados**, **Meus Barcos** e **Arquivados** (com opção de desarquivar a qualquer momento).
   * <img width="402" height="874" alt="my boats (1)" src="https://github.com/user-attachments/assets/3d96129b-1d20-4823-b8f7-59f558f64149" />

### 5. Dicionário de Dados (Modelo Entidade-Relação)

O Dicionário de Dados descreve a estrutura relacional implementada na base de dados MySQL (`origami_db`), especificando as tabelas, tipos de dados e restrições de integridade:

#### 1. Tabela: `utilizadores`
| Atributo | Tipo de Dados | Restrições | Descrição |
| :--- | :--- | :--- | :--- |
| `id_utilizador` | `INT` | `PK`, `AUTO_INCREMENT` | Identificador único do utilizador. |
| `email` | `VARCHAR(255)` | `NOT NULL`, `UNIQUE` | Endereço de email para autenticação (privado). |
| `password` | `VARCHAR(255)` | `NOT NULL` | Palavra-passe da conta. |
| `nickname` | `VARCHAR(50)` | `DEFAULT 'Anónimo'` | Nome público anónimo exibido nos barcos. |
| `avatar_id` | `INT` | `NULL` | Referência para o ícone escolhido pelo utilizador. |
| `data_criacao` | `DATETIME` | `DEFAULT CURRENT_TIMESTAMP` | Data e hora de registo na plataforma. |

#### 2. Tabela: `barcos`
| Atributo | Tipo de Dados | Restrições | Descrição |
| :--- | :--- | :--- | :--- |
| `id_barco` | `INT` | `PK`, `AUTO_INCREMENT` | Identificador único do barco. |
| `texto` | `TEXT` | `NOT NULL` | Conteúdo do desabafo escrito pelo utilizador. |
| `tag_emocao` | `VARCHAR(50)` | `NOT NULL` | Emoção associada ao desabafo (ex: Ansiedade, Esperança). |
| `cor` | `VARCHAR(50)` | `NOT NULL` | Código hexadecimal ou nome da cor do barco. |
| `posicao_top` | `FLOAT` | `NOT NULL` | Coordenada vertical (Y) no mapa. |
| `posicao_left` | `FLOAT` | `NOT NULL` | Coordenada horizontal (X) no mapa. |
| `data_lancamento` | `DATETIME` | `DEFAULT CURRENT_TIMESTAMP` | Data e hora em que o barco foi lançado. |
| `autor_id` | `INT` | `FK -> utilizadores(id_utilizador)`, `NOT NULL`, `ON DELETE CASCADE` | Utilizador que criou o barco. |

#### 3. Tabela: `registos_humor`
| Atributo | Tipo de Dados | Restrições | Descrição |
| :--- | :--- | :--- | :--- |
| `id_registo` | `INT` | `PK`, `AUTO_INCREMENT` | Identificador único do registo de humor. |
| `estado_espirito` | `VARCHAR(50)` | `NOT NULL` | Estado emocional registado no check-in diário. |
| `data_registo` | `DATE` | `NOT NULL` | Data do registo diário. |
| `utilizador_id` | `INT` | `FK -> utilizadores(id_utilizador)`, `NOT NULL`, `ON DELETE CASCADE` | Utilizador associado ao registo. |

#### 4. Tabela Associativa: `porto_seguro`
| Atributo | Tipo de Dados | Restrições | Descrição |
| :--- | :--- | :--- | :--- |
| `utilizador_id` | `INT` | `PK`, `FK -> utilizadores(id_utilizador)`, `ON DELETE CASCADE` | Utilizador que guardou ou arquivou o barco. |
| `barco_id` | `INT` | `PK`, `FK -> barcos(id_barco)`, `ON DELETE CASCADE` | Barco recolhido ou arquivado. |
| `data_recolha` | `DATETIME` | `DEFAULT CURRENT_TIMESTAMP` | Data e hora em que o barco foi recolhido. |
| `arquivado` | `BOOLEAN` | `DEFAULT FALSE` | `FALSE` = Guardado/Ativo; `TRUE` = Arquivado. |

### 6. BD Report: Guia de Dados (Base de Dados Exemplo)

Este guia ilustra os dados fictícios inseridos através do script `populate.sql` para simular o funcionamento da aplicação nos seus diferentes contextos de utilização:

#### 6.1. Dados de Exemplo: `utilizadores`
| id_utilizador | email | password | nickname | avatar_id |
| :--- | :--- | :--- | :--- | :--- |
| 1 | `joao.monge@ua.pt` | `hashpass1` | NavegadorSolitario | 1 |
| 2 | `maria.costa@ua.pt` | `hashpass2` | EstrelaDoMar | 2 |
| 3 | `rui.silva@ua.pt` | `hashpass3` | Farol | 3 |

#### 6.2. Dados de Exemplo: `barcos`
| id_barco | texto | tag_emocao | cor | posicao_top | posicao_left | autor_id |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | "Hoje o dia foi muito cansativo, mas consegui entregar o projeto de PDM." | Esperança | amarelo | 150.5 | 200.0 | 1 |
| 2 | "Sinto-me um pouco ansiosa com a apresentação de amanhã." | Ansiedade | azul | 300.0 | 100.5 | 2 |
| 3 | "Que paz estar a ouvir o som do mar agora enquanto programo." | Paz | branco | 450.2 | 320.1 | 3 |
| 4 | "Tenho medo de não conseguir acabar o relatório a tempo." | Ansiedade | vermelho | 120.0 | 80.0 | 1 |

#### 6.3. Dados de Exemplo: `registos_humor`
| id_registo | estado_espirito | data_registo | utilizador_id |
| :--- | :--- | :--- | :--- |
| 1 | Calmo | 2026-11-08 | 1 |
| 2 | Ansioso | 2026-11-08 | 2 |
| 3 | Motivado | 2026-11-08 | 3 |

#### 6.4. Dados de Exemplo: `porto_seguro`
| utilizador_id | barco_id | arquivado | Contexto Simulado |
| :--- | :--- | :--- | :--- |
| 1 | 2 | `FALSE` | NavegadorSolitario guardou o barco de ansiedade da EstrelaDoMar. |
| 2 | 3 | `FALSE` | EstrelaDoMar guardou o barco de paz do Farol. |
| 3 | 1 | `FALSE` | Farol guardou o barco de esperança do NavegadorSolitario. |

### Poster
<img width="1587" height="2245" alt="ORIGAMI" src="https://github.com/user-attachments/assets/6018a72c-cccb-4509-98e1-6b5e581d1d0c" />

