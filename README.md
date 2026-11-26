# Eat Everything (App Flutter) — Aplicativo de Receita

Aplicativo mobile desenvolvido em Flutter para explorar receitas, pesquisar por nome, visualizar ingredientes e modo de preparo completo e gerenciar uma lista de favoritos durante a sessão. Os dados são consumidos em tempo real da API pública [DummyJSON Recipes](https://dummyjson.com/docs/recipes).

## Funcionalidades

- **Tela Principal (Explorar):** exibe a identidade visual do aplicativo, atalho direto para a pesquisa e carrega automaticamente as receitas da API na abertura, com suporte a atualização por gesto (*pull-to-refresh*).
- **Listagem de Receitas:** apresenta cards com imagem, título, tempo total de preparo, dificuldade e avaliação, além de alternativa visual (*fallback*) caso a imagem esteja ausente ou falhe ao carregar.
- **Pesquisa Remota:** realiza busca por nome no endpoint `/recipes/search?q=`, tratando espaços extras (`.trim()`), impedindo buscas vazias com mensagem de orientação e oferecendo ações para limpar a busca ou voltar para todas as receitas.
- **Detalhes da Receita:** exibe imagem ampliada, tipos de refeição (`mealType`), tempo total, porções, avaliação, lista de ingredientes e passos numerados do modo de preparo com rolagem completa.
- **Favoritos na Sessão:** permite adicionar e remover receitas sem duplicatas (controle por `id`), mantendo sincronização em tempo real entre todas as telas por meio de uma única fonte de verdade (`FavoritosController`).
- **Estados de Carregamento, Erro e Vazio:** exibe indicador visual durante requisições (bloqueando cliques repetidos), trata falhas de rede, tempo limite (`TimeoutException`) e JSON inválido (`FormatException`) com botão **Tentar novamente**, e diferencia claramente pesquisa sem resultados, erro de rede e lista de favoritos vazia.
- **Navegação Persistente:** utiliza barra inferior (`NavigationBar`) com `IndexedStack` (abas **Explorar**, **Favoritos** e **Perfil**), preservando o estado das abas e o contexto da pesquisa ao abrir e retornar dos detalhes.

## Integração com a API

- **Base URL:** `https://dummyjson.com/recipes`
- **Listagem:** `GET /recipes`
- **Pesquisa:** `GET /recipes/search?q={termo}`
- **Estratégia para Detalhes:** o aplicativo reaproveita o objeto completo `Receita` já recebido na listagem ou na pesquisa, pois a API DummyJSON retorna todos os campos necessários (`ingredients`, `instructions`, `prepTimeMinutes`, `cookTimeMinutes`, `servings`, `rating`, `mealType`, `difficulty` e `image`) na resposta inicial. Isso evita requisições redundantes e torna a abertura dos detalhes imediata.

## Estrutura do Projeto

```text
lib/
├── main.dart                         # Ponto de entrada da aplicação
├── Principal.dart                    # MaterialApp e navegação inferior (IndexedStack)
├── TelaExplorar.dart                 # Listagem principal de receitas da API
├── TelaPesquisa.dart                 # Pesquisa remota por nome e tratamento de estados
├── TelaDetalhes.dart                 # Ingredientes, modo de preparo e informações completas
├── TelaFavoritos.dart                # Consulta e remoção de receitas favoritadas na sessão
├── Perfil.dart                       # Resumo do app e contador de receitas salvas
├── controllers/
│   └── favoritos_controller.dart     # Fonte única de verdade dos favoritos (ChangeNotifier)
├── models/
│   └── receita.dart                  # Modelo de dados com parsing seguro do JSON
├── services/
│   └── receita_service.dart          # Requisições HTTP assíncronas e validação de resposta
└── widgets/
    └── receita_card.dart             # Card reutilizável de receita com fallback de imagem
```

## SDK e Dependências

- **Framework:** Flutter (Material 3)
- **Dart SDK:** `^3.13.5`
- **Dependências (`pubspec.yaml`):**
    - `flutter` (SDK)
    - `cupertino_icons: ^1.0.8`
    - `http: ^1.2.2`
- **Dependências de desenvolvimento:**
    - `flutter_test` (SDK)
    - `flutter_lints: ^6.0.0`

## Instruções de Execução

### Pré-requisitos
- Flutter SDK instalado e configurado no PATH (com Dart SDK `^3.13.5` ou compatível).
- Emulador Android/iOS, dispositivo físico conectado ou navegador Chrome.
- Conexão com a internet para consumo da API DummyJSON.

### Passo a passo

1. Clone o repositório:
   ```bash
   git clone [https://github.com/pedrohz18/ProjetoFlutterAppReceitas.git](https://github.com/pedrohz18/ProjetoFlutterAppReceitas.git)
   ```
2. Acesse a pasta do projeto:
   ```bash
   cd ProjetoFlutterAppReceitas
   ```
3. Instale as dependências:
   ```bash
   flutter pub get
   ```
4. Execute o aplicativo:
   ```bash
   flutter run
   ```







