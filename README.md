# Bataki

Jogo desenvolvido como teste técnico utilizando Godot Engine.

## Tecnologias utilizadas

- Godot Engine 4.7
- GDScript
- SQLite

## Banco de dados

Foi utilizado SQLite para persistência dos dados dos jogadores.

Dados armazenados:

- Nome do jogador
- E-mail
- Empresa
- Pontuação final
- Data e hora da partida

A integração com o banco foi realizada utilizando o plugin Godot SQLite.

## Como executar o projeto pelo Godot

1. Instale o Godot Engine 4.7.
2. Abra o Godot Project Manager.
3. Clique em "Import".
4. Selecione o arquivo `project.godot`.
5. Aguarde o carregamento do projeto.
6. Execute utilizando o botão Play do Godot.

## Como executar o aplicativo Windows

1. Baixe o executável disponibilizado na entrega.
2. Extraia os arquivos, caso necessário.
3. Execute o arquivo `.exe`.

## Como compilar

1. Abra o projeto no Godot Engine 4.7.
2. Acesse: project > export
3. Selecione o preset **Windows Desktop**.
4. Clique em **Export Project**.
5. Escolha o local de saída do executável.

## Decisões técnicas

- O projeto foi desenvolvido utilizando Godot Engine 4.7 pela facilidade de gerenciamento de cenas, criação de interfaces e suporte multiplataforma.
- A estrutura do projeto foi organizada utilizando cenas (`.tscn`) separadas e scripts (`.gd`) independentes para facilitar manutenção e evolução.
- SQLite foi escolhido como banco de dados por ser uma solução leve, local e sem necessidade de servidor externo.
- A entrada do jogador foi implementada considerando interação via mouse e dispositivos touchscreen.
- A persistência dos dados permite armazenar informações da partida para consulta posterior.

## Estrutura do projeto

Principais arquivos e diretórios:

- `project.godot` — arquivo principal de configuração do projeto Godot.
- Arquivos `.tscn` — responsáveis pelas cenas e interfaces do jogo.
- Arquivos `.gd` — scripts contendo a lógica da aplicação.
- `assets/` — imagens, fontes e recursos visuais.
- `addons/godot-sqlite/` — plugin utilizado para integração com SQLite.

## Versão

Projeto desenvolvido utilizando:

**Godot Engine 4.7**
