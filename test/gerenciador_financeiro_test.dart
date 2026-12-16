import 'package:gerenciador_financeiro/gerenciador.dart';
import 'package:test/test.dart';

void main() {
  test('calcula receitas, despesas, saldo e gastos por categoria', () {
    Gerenciador g = Gerenciador();
    g.adicionar('Salário', 3000, 'receita', 'Salário');
    g.adicionar('Aluguel', 1000, 'despesa', 'Moradia');
    g.adicionar('Mercado', 500, 'despesa', 'Alimentação');

    expect(g.totalReceitas(), 3000);
    expect(g.totalDespesas(), 1500);
    expect(g.saldo(), 1500);
    expect(g.gastosPorCategoria()['Moradia'], 1000);
  });

  test('remover atualiza o saldo', () {
    Gerenciador g = Gerenciador();
    g.adicionar('Salário', 3000, 'receita', 'Salário');
    g.adicionar('Aluguel', 1000, 'despesa', 'Moradia');

    expect(g.remover(2), true);
    expect(g.saldo(), 3000);
    expect(g.remover(99), false);
  });
}
