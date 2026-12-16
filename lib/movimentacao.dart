import 'funcoes.dart';

class Movimentacao {
  int id;
  String descricao;
  double valor;
  String tipo;
  String categoria;

  Movimentacao(this.id, this.descricao, this.valor, this.tipo, this.categoria);

  String exibir() {
    return 'ID: $id | ${tipo.toUpperCase()} | $categoria | $descricao | ${formatarReal(valor)}';
  }
}
