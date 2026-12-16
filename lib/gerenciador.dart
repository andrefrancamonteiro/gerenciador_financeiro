import 'funcoes.dart';
import 'movimentacao.dart';

class Gerenciador {
  List<Movimentacao> movimentacoes = [];
  int proximoId = 1;

  void adicionar(String descricao, double valor, String tipo, String categoria) {
    Movimentacao nova = Movimentacao(proximoId, descricao, valor, tipo, categoria);
    movimentacoes.add(nova);
    proximoId++;
  }

  bool remover(int id) {
    for (int i = 0; i < movimentacoes.length; i++) {
      if (movimentacoes[i].id == id) {
        movimentacoes.removeAt(i);
        return true;
      }
    }
    return false;
  }

  List<Movimentacao> filtrarPorTipo(String tipo) {
    List<Movimentacao> resultado = [];
    for (Movimentacao m in movimentacoes) {
      if (m.tipo == tipo) {
        resultado.add(m);
      }
    }
    return resultado;
  }

  List<Movimentacao> filtrarPorCategoria(String categoria) {
    List<Movimentacao> resultado = [];
    for (Movimentacao m in movimentacoes) {
      if (m.categoria.toLowerCase() == categoria.toLowerCase()) {
        resultado.add(m);
      }
    }
    return resultado;
  }

  double totalReceitas() {
    double total = 0;
    for (Movimentacao m in movimentacoes) {
      if (m.tipo == 'receita') {
        total += m.valor;
      }
    }
    return total;
  }

  double totalDespesas() {
    double total = 0;
    for (Movimentacao m in movimentacoes) {
      if (m.tipo == 'despesa') {
        total += m.valor;
      }
    }
    return total;
  }

  double saldo() {
    return totalReceitas() - totalDespesas();
  }

  Map<String, double> gastosPorCategoria() {
    Map<String, double> gastos = {};
    for (Movimentacao m in movimentacoes) {
      if (m.tipo == 'despesa') {
        if (gastos.containsKey(m.categoria)) {
          gastos[m.categoria] = gastos[m.categoria]! + m.valor;
        } else {
          gastos[m.categoria] = m.valor;
        }
      }
    }
    return gastos;
  }

  Future<void> mostrarResumo() async {
    print('Carregando resumo financeiro...');
    await Future.delayed(Duration(seconds: 2));

    print('');
    print('======== RESUMO FINANCEIRO ========');
    print('Total de receitas: ${formatarReal(totalReceitas())}');
    print('Total de despesas: ${formatarReal(totalDespesas())}');
    print('Saldo: ${formatarReal(saldo())}');
    print('');
    print('Gastos por categoria:');

    Map<String, double> gastos = gastosPorCategoria();
    if (gastos.isEmpty) {
      print('Nenhuma despesa cadastrada.');
    } else {
      for (String categoria in gastos.keys) {
        print('- $categoria: ${formatarReal(gastos[categoria]!)}');
      }
    }
    print('===================================');
  }
}
