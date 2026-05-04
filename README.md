# Backend Web com Haskell + Scotty

---

## 1. Identificação

- **Nome:** Renata Fonseca  
- **Curso:** Sistemas de Informação

---

## 2. Tema/objetivo

O projeto consiste no desenvolvimento de um **backend web em Haskell utilizando Scotty**, com foco na criação de um sistema de gerenciamento de disciplinas e organização de estudos.

O objetivo principal do sistema é permitir o cadastro de usuários e disciplinas, com uma base que pode criar sugestões de organização e priorização do tempo de estudo entre diferentes matérias.

O projeto aplica conceitos de programação funcional, como:

- funções puras para manipulação de dados  
- uso de listas como estrutura principal  
- separação entre lógica de negócio e camada web  
- imutabilidade de dados  

---

## 3. Processo de desenvolvimento

O projeto nasceu da necessidade de simplificar a organização de disciplinas acadêmicas. O que começou como uma ideia simples evoluiu para um backend estruturado, desenhado especificamente para o contexto universitário. O sistema atua como uma ferramenta de apoio para estudantes que enfrentam o desafio de gerir o tempo livre em meio a uma rotina de múltiplas disciplinas simultâneas.

### Evolução da ideia

A ideia inicial surgiu da experiência como estudante com múltiplas disciplinas simultâneas. Isso levou à proposta de um sistema que pudesse:

- organizar disciplinas  
- apoiar a priorização de estudos  
- auxiliar na gestão do tempo livre  

O objetivo foi desenvolver algo alinhado à realidade acadêmica.

---

### Decisões de desenvolvimento

- Estruturação do projeto utilizando Haskell com Scotty para construção da API (requisito do trabalho)
- Escolha do Cabal como sistema de build e gerenciamento de dependências, em vez de outras abordagens, por ser o padrão mais utilizado no ecossistema Haskell
- Execução e desenvolvimento do projeto de forma local utilizando VS Code, facilitando o processo de teste e depuração
- Separação clara entre:
  - lógica funcional (funções puras responsáveis pelas regras do sistema)
  - camada web (Scotty responsável pelas requisições HTTP e respostas)
- Criação de um arquivo separado logic.hs para manter a lógica do sistema isolada e facilitar testes independentes
- Organização do projeto com auxílio de ferramentas de IA para ajuste de dependências e configuração do arquivo .cabal
- Decisão inicial de não implementar frontend, com foco exclusivo no backend para aprofundar o entendimento de programação funcional e construção de APIs  

---

### Dificuldades encontradas

Durante o desenvolvimento surgiram algumas dificuldades importantes:

- identificação correta de imports necessários no Haskell + Scotty  
- dependências e configuração inicial do projeto  
- erros frequentes de indentação em Haskell, devido à sensibilidade da linguagem a espaçamento, o que gerou dificuldades recorrentes e ainda deixa algumas dúvidas em relação ao comportamento de indentação, mesmo após correções manuais  
- uso de IA (ChatGPT e Gemini) para entender erros e estrutura do projeto  

As ferramentas de IA ajudaram na compreensão dos problemas, mas não resolveram automaticamente os erros.

Também foi percebido que:

- o ChatGPT (versão free) após algumas interações pode perder precisão na análise de erros, sendo necessário iniciar novas conversas para obter respostas mais confiáveis  
- o Gemini manteve boa consistência, mas também foi necessário reiniciar sessões em alguns momentos para melhorar a qualidade das respostas  

---

### Programação funcional no projeto

A programação funcional foi aplicada diretamente na lógica do sistema:

- uso de funções puras para manipulação de dados  
- listas como estrutura principal do sistema  
- lógica mais compacta e organizada  
- composição de funções para operações como adicionar e remover disciplinas  

Isso resultou em um código mais limpo, modular e fácil de testar.

---

### Organização e testes da lógica

Antes da integração com a API, a lógica foi testada separadamente.

Foi utilizado o próprio terminal do VSCode com comandos:
-cabal repl
-load logic
-chamar a função com parâmetros de teste

## 5. Execução

Para executar o projeto, é necessário ter instalado o **GHC (Glasgow Haskell Compiler)** e o **Cabal**, responsável pelo gerenciamento do projeto e das dependências.

---

### Dependências do projeto

As dependências estão declaradas no arquivo `.cabal` e são instaladas automaticamente pelo Cabal durante o build:

- scotty ^>=0.12  
- text  
- aeson  
- sqlite-simple  
- wai-extra  
- http-types  
- time  
- transformers  

---

### Compilação e execução

-cabal update
-cabal build
-cabal run

Após iniciar o servidor, a aplicação ficará disponível em: http://localhost:3000

Testes das rotas (POST / PUT / DELETE)
Como o projeto não possui frontend, as rotas foram testadas diretamente utilizando requisições HTTP via terminal (PowerShell).

Exemplo utilizando Invoke-RestMethod:
Invoke-RestMethod -Method POST `
-Uri "http://localhost:3000/rota" `
-ContentType "application/json" `
-Body '{ "chave": "valor" }'

O corpo da requisição deve estar no formato JSON válido, contendo os dados esperados pela API.

## 7. Resultado final

O resultado final é uma API backend funcional em Haskell, que permite:

- gerenciamento de usuários  
- cadastro de disciplinas  
- manipulação de dados via API REST  
- lógica funcional separada e testável  

📌 **Demonstração: Foi necessário adicionar o vídeo no youtube. O link levará a demonstração.

[▶️ Ver vídeo](https://youtu.be/Mhnq99PSnIo)

No ínico do vídeo mostro que adicionei disciplinas, cargas horárias e data de prova, quando existente, para o Usuário 2, com a rota POST.
Ao longo do vídeo, acesso a rota que lista usuário 2 com seu nome e o tempo disponível de estudo, após listo as disciplinas e suas informações do Usuário 2, para finalizar a rota schedule, a qual da a sugestão de horas de estudo para cada disciplina com a sua prioridade.

---

## 8. Uso de IA

### 8.1 Ferramentas utilizadas

- ChatGPT (GPT-5.3-mini, plano Free)  
- Google Gemini  

---

### 8.2 Interações relevantes com IA

#### Interação 1

- **Objetivo:** configuração inicial de imports e dependências  
- **Prompt:** “quais imports preciso para Scotty em Haskell”  
- **Aproveitado:** lista inicial de dependências  
- **Ajustes:** adaptação ao projeto real  

---

#### Interação 2

- **Objetivo:** organização do arquivo `.cabal`  
- **Prompt:** “como configurar cabal para projeto Scotty”  
- **Aproveitado:** estrutura base do arquivo  
- **Ajustes:** dependências corretas do projeto  

---

#### Interação 3

- **Objetivo:** erro de indentação em Haskell  
- **Prompt:** “erro de indentação Haskell Scotty não compila”  
- **Aproveitado:** explicação do problema  
- **Ajustes:** correção manual no código  

---

#### Interação 4

- **Objetivo:** separação de lógica funcional  
- **Prompt:** “como separar lógica pura do Scotty em Haskell”  
- **Aproveitado:** ideia de `logic.hs`  
- **Ajustes:** implementação adaptada  

---

### 8.3 Exemplo de limitação da IA

Algumas respostas da IA sugeriram soluções genéricas que não consideravam corretamente erros específicos de Haskell.

- **Problema:** erro de compilação por indentação  
- **Solução:** correção manual linha por linha  

---

### 8.4 Comentário pessoal sobre IA

O uso de IA foi importante para acelerar o desenvolvimento e compreender estruturas iniciais do projeto, como a criação de APIs e o funcionamento de um backend.

No entanto, foi necessário lidar com algumas limitações:

- o ChatGPT (versão free) perdeu precisão após algumas interações, exigindo novas conversas para respostas mais confiáveis  
- o Gemini manteve consistência por mais tempo, mas também precisou de reinicialização em alguns momentos  

Além disso, a IA ajudou na organização do arquivo `.cabal`, que foi essencial para o funcionamento correto do projeto.

Apesar desse suporte, a maior parte da correção final foi feita manualmente, principalmente em relação à indentação e estrutura do código, o que contribuiu para consolidar um pouco mais o aprendizado sobre Haskell.

### 9. Referências e créditos
- Cabal Documentation: https://cabal.readthedocs.io/  
- Site inspiração: https://cronogramaestudo.com.br/
- ChatGPT (OpenAI)/Gemini: auxílio em estrutura, debug e organização
- Materiais de aula da disciplina Paradigmas de Programação
- Familiar formado em Ciência da Computação
- Videos no youtube haskell + backend (olhei muitos, não tenho link específico)

