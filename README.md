# Receitas Culinarias App

Aplicativo Flutter desenvolvido para o trabalho final da disciplina Desenvolvimento Mobile com Flutter.

## Funcionalidades

- Tela inicial com listagem de receitas.
- Pesquisa por nome e por ingrediente.
- Filtro por categorias.
- Consulta online usando HTTP e JSON pela API TheMealDB.
- Detalhes da receita com ingredientes e modo de preparo passo a passo.
- Favoritos persistidos com SharedPreferences.
- Cadastro de receitas autorais com formulario e validacao.
- Perfil simples do usuario.
- Navegacao entre telas com Navigator push/pop.

## Como executar

1. Abra a pasta receita_app no terminal.
2. Execute flutter pub get.
3. Execute flutter run -d chrome para web ou selecione um emulador/dispositivo disponivel.

## Estrutura principal

- lib/main.dart: inicializacao do app e navegacao inferior.
- lib/models: classes de dados, incluindo POO com heranca.
- lib/screens: telas do aplicativo.
- lib/services: consumo de API e persistencia local.
- lib/widgets: componentes reutilizaveis da interface.
