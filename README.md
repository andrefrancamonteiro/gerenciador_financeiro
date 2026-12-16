# Meu Gerenciador Financeiro

**Integrantes:** André França Monteiro

**Trilha:** Mobile

**Vídeo:** https://youtu.be/43N5aCAiOsQ

## Descrição
Gerenciador financeiro feito em Dart que roda no terminal. Permite registrar
receitas e despesas, listar, filtrar, remover e ver um resumo com o saldo e
os gastos por categoria. Os dados ficam salvos só na memória enquanto o programa roda. Fiz a gravação do vídeo pelo OBS Studio e o link é para o YouTube.

## Funcionalidades
- Cadastrar receitas e despesas (descrição, valor, tipo e categoria, com ID automático)
- Listar todas as movimentações
- Filtrar por tipo ou por categoria
- Remover uma movimentação pelo ID
- Resumo financeiro com total de receitas, despesas, saldo e gastos por categoria
  (com uma mensagem de carregamento usando Future.delayed)
- Validação de valores e textos vazios com try/catch

## Como executar
1. Instale o Dart SDK: https://dart.dev/get-dart
2. Dentro da pasta do projeto, rode:

```
dart pub get
dart run
```

## Uso de IA

Usei IA para gerar o esqueleto do projeto e após isso fui incrementando. Também usei para gerar os casos de teste do projeto
