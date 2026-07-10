import 'dart:io';

class Utils {
  void limparConsole() {
    print("\x1B[2J\x1B[0;0H");
  }

  void optionsMenu() {
    stdout.writeln("1 - Cadastrar contato");
    stdout.writeln("2 - Listar contatos");
    stdout.writeln("3 - Buscar contato");
    stdout.writeln("4 - Deletar contato");
    stdout.writeln("5 - Atualizar contato");
    stdout.writeln("6 - Logs");
    stdout.writeln("7 - Sair");
  }
}
