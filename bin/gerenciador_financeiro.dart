import 'dart:io';

import 'package:gerenciador_financeiro/funcoes.dart';
import 'package:gerenciador_financeiro/gerenciador.dart';
import 'package:gerenciador_financeiro/movimentacao.dart';

Gerenciador gerenciador = Gerenciador();

void main() async {
  print('==========================================');
  print('       MEU GERENCIADOR FINANCEIRO');
  print('==========================================');
  print('Bem-vindo! Vamos organizar suas finanças.');

  String opcao = '';

  while (opcao != '0') {
    print('');
    print('------------- MENU -------------');
    print('1 - Cadastrar movimentação');
    print('2 - Listar movimentações');
    print('3 - Filtrar movimentações');
    print('4 - Remover movimentação');
    print('5 - Resumo financeiro');
    print('0 - Sair');
    stdout.write('Escolha uma opção: ');
    opcao = (stdin.readLineSync() ?? '0').trim();

    try {
      if (opcao == '1') {
        cadastrar();
      } else if (opcao == '2') {
        listar(gerenciador.movimentacoes);
      } else if (opcao == '3') {
        filtrar();
      } else if (opcao == '4') {
        remover();
      } else if (opcao == '5') {
        await gerenciador.mostrarResumo();
      } else if (opcao == '0') {
        print('Saindo... Até logo!');
      } else {
        print('Opção inválida! Digite um número de 0 a 5.');
      }
    } catch (e) {
      print('Ocorreu um erro: $e');
    }
  }
}

void cadastrar() {
  print('');
  print('1 - Receita');
  print('2 - Despesa');
  stdout.write('Tipo: ');
  String escolha = (stdin.readLineSync() ?? '').trim();

  String tipo;
  if (escolha == '1') {
    tipo = 'receita';
  } else if (escolha == '2') {
    tipo = 'despesa';
  } else {
    print('Tipo inválido!');
    return;
  }

  String descricao = lerTexto('Descrição: ');
  double valor = lerValor();
  String categoria = lerTexto('Categoria (ex: Salário, Alimentação, Transporte, Lazer): ');

  gerenciador.adicionar(descricao, valor, tipo, categoria);
  print('Movimentação cadastrada com sucesso!');
}

void listar(List<Movimentacao> lista) {
  print('');
  if (lista.isEmpty) {
    print('Nenhuma movimentação encontrada.');
    return;
  }
  for (Movimentacao m in lista) {
    print(m.exibir());
  }
}

void filtrar() {
  print('');
  print('1 - Filtrar por tipo');
  print('2 - Filtrar por categoria');
  stdout.write('Escolha: ');
  String escolha = (stdin.readLineSync() ?? '').trim();

  if (escolha == '1') {
    print('1 - Receitas');
    print('2 - Despesas');
    stdout.write('Tipo: ');
    String tipo = (stdin.readLineSync() ?? '').trim();

    if (tipo == '1') {
      listar(gerenciador.filtrarPorTipo('receita'));
    } else if (tipo == '2') {
      listar(gerenciador.filtrarPorTipo('despesa'));
    } else {
      print('Tipo inválido!');
    }
  } else if (escolha == '2') {
    String categoria = lerTexto('Categoria: ');
    listar(gerenciador.filtrarPorCategoria(categoria));
  } else {
    print('Opção inválida!');
  }
}

void remover() {
  if (gerenciador.movimentacoes.isEmpty) {
    print('Não há movimentações para remover.');
    return;
  }

  listar(gerenciador.movimentacoes);
  stdout.write('Digite o ID da movimentação que deseja remover: ');

  try {
    int id = int.parse((stdin.readLineSync() ?? '').trim());

    if (gerenciador.remover(id)) {
      print('Movimentação removida!');
      print('Saldo atualizado: ${formatarReal(gerenciador.saldo())}');
    } else {
      print('Não existe movimentação com o ID $id.');
    }
  } on FormatException {
    print('ID inválido! Digite um número inteiro.');
  }
}
