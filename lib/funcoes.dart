import 'dart:io';

String formatarReal(double valor) {
  return 'R\$ ${valor.toStringAsFixed(2).replaceAll('.', ',')}';
}

String lerTexto(String mensagem) {
  while (true) {
    stdout.write(mensagem);
    String texto = (stdin.readLineSync() ?? '').trim();

    if (texto.isEmpty) {
      print('Erro: esse campo não pode ficar vazio.');
    } else {
      return texto;
    }
  }
}

double lerValor() {
  while (true) {
    stdout.write('Valor (R\$): ');
    String texto = (stdin.readLineSync() ?? '').trim();
    texto = texto.replaceAll(',', '.');

    try {
      double valor = double.parse(texto);

      if (valor.isNaN || valor.isInfinite) {
        print('Erro: digite um número válido.');
      } else if (valor <= 0) {
        print('Erro: o valor precisa ser maior que zero.');
      } else {
        return valor;
      }
    } catch (e) {
      print('Erro: digite apenas números. Exemplo: 150 ou 89,90');
    }
  }
}
