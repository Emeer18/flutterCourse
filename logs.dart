import 'dart:io';

enum LogType { criar, deletar, atualizar }

class Logs {
  List<LogType> resumeLogs = [];
  List<String> logsList = [];

  void logs(String tipo, String nome, {LogType? logType}) {
    DateTime now = DateTime.now();

    if (LogType.criar == logType) {
      String text = "$tipo: $nome - ${now.toString().split('.').first}";
      logsList.add(text);
    } else if (LogType.deletar == logType) {
      String text = "$tipo: $nome - ${now.toString().split('.').first}";
      logsList.add(text);
    } else if (LogType.atualizar == logType) {
      String text = "$tipo: $nome - ${now.toString().split('.').first}";
      logsList.add(text);
    }
  }

  void informLogs() {
    int countCriar = 0;
    int countDeletar = 0;
    int countAtualizar = 0;

    for (int i = 0; i < logsList.length; i++) {
      stdout.writeln(logsList[i]);
    }

    for (LogType log in resumeLogs) {
      if (log == LogType.criar) {
        countCriar++;
      } else if (log == LogType.deletar) {
        countDeletar++;
      } else if (log == LogType.atualizar) {
        countAtualizar++;
      }
    }

    stdout.writeln("\nResumo de ações:");
    stdout.writeln("Contatos criados: $countCriar");
    stdout.writeln("Contatos deletados: $countDeletar");
    stdout.writeln("Contatos atualizados: $countAtualizar");
  }
}
