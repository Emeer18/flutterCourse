import 'dart:developer';
import 'dart:ffi';
import 'dart:io';

List<String> nomes = [];
List<String> telefones = [];
List<String> emails = [];
List<String> logsList = [];
List<LogType> resumeLogs = [];

enum LogType { criar, deletar, atualizar }

void main() {
  limparConsole();
  carregar();
  String optionMenu = "";
  final regex = RegExp(r'^\d+$');

  stdout.writeln("Bem-vindo ao sistema de contatos!");

  stdout.writeln("Digite a opção desejada");
  optionsMenu();

  while (optionMenu != "7") {
    optionMenu = stdin.readLineSync()!;

    switch (optionMenu) {
      case "1":
        limparConsole();
        stdout.writeln("Digite a quantia de contatos que deseja cadastrar:");

        int quantidade;

        while (true) {
          String? input = stdin.readLineSync();
          if (input != null && regex.hasMatch(input) && int.parse(input) > 0) {
            quantidade = int.parse(input);
            break;
          }
          stdout.writeln(
            "Entrada inválida! Por favor, digite um número inteiro.",
          );
        }

        cadastrarContato(quantidade);

        break;

      case "2":
        {
          limparConsole();
          int encontrados = 0;
          for (int i = 0; i < nomes.length; i++) {
            stdout.writeln("Id: ${i + 1}");
            stdout.writeln("Nome: ${nomes[i]}");
            stdout.writeln("Telefone: ${telefones[i]}");
            stdout.writeln("Email: ${emails[i]}");
            stdout.writeln("------------------------");
            encontrados++;
          }

          temContato(encontrados);
          break;
        }

      case "3":
        {
          limparConsole();
          stdout.writeln("Digite o nome do contato que deseja buscar:");
          String? nomeBusca = stdin.readLineSync();
          limparConsole();

          stdout.writeln("Contatos : \n");
          int encontrados = 0;
          for (int i = 0; i < nomes.length; i++) {
            if (nomes[i].toLowerCase().contains(nomeBusca!.toLowerCase())) {
              stdout.writeln("Id: ${i + 1}");
              stdout.writeln("Nome: ${nomes[i]}");
              stdout.writeln("Telefone: ${telefones[i]}");
              stdout.writeln("Email: ${emails[i]}");
              stdout.writeln("------------------------");
              encontrados++;
            }
          }
          temContato(encontrados);
        }

      case "4":
        {
          stdout.writeln("Digite o Id do contato que deseja deletar:");
          int id = int.parse(stdin.readLineSync()!);
          deletarContato(id);

          break;
        }

      case "5":
        {
          limparConsole();
          stdout.writeln("Digite o Id do contato que deseja atualizar:");
          int id = int.parse(stdin.readLineSync()!);
          atualizarContato(id);
          break;
        }

      case "6":
        {
          limparConsole();
          stdout.writeln("Logs:\n");
          informLogs();
          stdout.writeln('');
          optionsMenu();
          break;
        }

      case "7":
        {
          limparConsole();
          print("Saindo do sistema.");
          break;
        }

      default:
        {
          limparConsole();
          stdout.writeln("Opção inválida!");
          optionsMenu();
          continue;
        }
    }
  }
}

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

void deletarContato(int id) {
  if (id > 0 && id <= nomes.length) {
    stdout.writeln(
      "Você tem certeza que deseja deletar o contato ${nomes[id - 1]}? (s/n)",
    );
    String? confirmacao = stdin.readLineSync();
    if (confirmacao == "s" || confirmacao == "S") {
      int index = id - 1;
      nomes.removeAt(index);
      telefones.removeAt(index);
      emails.removeAt(index);
      limparConsole();
      stdout.writeln("Contato deletado com sucesso!\n");
      logs("Deletou", nomes[index], logType: LogType.deletar);
      resumeLogs.add(LogType.deletar);
      salvar();
      optionsMenu();
    } else {
      limparConsole();
      stdout.writeln("Operação cancelada. Nenhum contato foi deletado.\n");
      optionsMenu();
    }
  } else {
    limparConsole();
    stdout.writeln("Id inválido! Nenhum contato foi deletado.\n");
    optionsMenu();
  }
}

void cadastrarContato(int quantidade) {
  for (int i = 0; i < quantidade; i++) {
    limparConsole();
    stdout.writeln("Contato ${i + 1}");

    String nome = validaNome('Nome:');
    stdout.writeln("Telefone:");
    String telefone = validaTelefoneFormat();
    stdout.writeln("Email:");
    String email = validaEmailFormat();

    nomes.add(nome);
    telefones.add(telefone);
    emails.add(email);
    limparConsole();
    stdout.writeln("Contato cadastrado com sucesso!");
    logs("Cadastrou", nome, logType: LogType.criar);
    resumeLogs.add(LogType.criar);
    optionsMenu();
    salvar();
  }
}

void atualizarContato(int id) {
  if (id > 0 && id <= nomes.length) {
    int index = id - 1;
    limparConsole();
    stdout.writeln("Atualizando contato ${id}:");
    String nome = validaNome('Nome:');
    stdout.writeln("Telefone:");
    String telefone = validaTelefoneFormat();
    stdout.writeln("Email:");
    String email = validaEmailFormat();

    nomes[index] = nome;
    telefones[index] = telefone;
    emails[index] = email;

    limparConsole();
    stdout.writeln("Contato atualizado com sucesso!\n");
    logs("Atualizou", nome, logType: LogType.atualizar);
    optionsMenu();
    resumeLogs.add(LogType.atualizar);
    salvar();
  } else {
    limparConsole();
    stdout.writeln("Id inválido! Nenhum contato foi atualizado.\n");
    optionsMenu();
  }
}

String validaNome(String? text) {
  while (true) {
    stdout.writeln(text);

    String? input = stdin.readLineSync()!;
    if (input != null && input.isNotEmpty && !nomeDuplicado(input)) {
      return input;
    } else if (nomeDuplicado(input)) {
      stdout.writeln("Nome já cadastrado! Por favor, digite outro nome.");
    } else {
      stdout.writeln("Campo inválido! Por favor, digite novamente.");
    }
  }
}

void temContato(quantia) {
  if (quantia == 0) {
    limparConsole();
    stdout.writeln("Nenhum contato encontrado.\n");
    optionsMenu();
  } else {
    stdout.writeln("Contatos : $quantia\n");
    optionsMenu();
  }
}

String validaEmailFormat() {
  final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
  String email = stdin.readLineSync()!;
  while (true) {
    if (email.isEmpty || !regex.hasMatch(email)) {
      stdout.writeln("E-mail inválido! Por favor, digite novamente.");
      email = stdin.readLineSync()!;
    } else if (emailDuplicado(email)) {
      stdout.writeln("E-mail já cadastrado! Por favor, digite novamente.");
      email = stdin.readLineSync()!;
    } else {
      break;
    }
  }
  return email;
}

String validaTelefoneFormat() {
  final regex = RegExp(
    r'^(\+?\d{1,3}[-.\s]?)?\(?\d{1,4}?\)?[-.\s]?\d{1,4}[-.\s]?\d{1,9}$',
  );
  String telefone = stdin.readLineSync()!;
  while (true) {
    if (telefone.isEmpty || !regex.hasMatch(telefone)) {
      stdout.writeln("Telefone inválido! Por favor, digite novamente.");
      telefone = stdin.readLineSync()!;
    } else if (telefoneDuplicado(telefone)) {
      stdout.writeln("Telefone já cadastrado! Por favor, digite novamente.");
      telefone = stdin.readLineSync()!;
    } else {
      break;
    }
  }
  return telefone;
}

bool nomeDuplicado(String nome) {
  for (String existingNome in nomes) {
    if (existingNome.toLowerCase() == nome.toLowerCase()) {
      return true;
    }
  }
  return false;
}

bool emailDuplicado(String email) {
  for (String existingEmail in emails) {
    if (existingEmail.toLowerCase() == email.toLowerCase()) {
      return true;
    }
  }
  return false;
}

bool telefoneDuplicado(String telefone) {
  for (String existingTelefone in telefones) {
    if (existingTelefone == telefone) {
      return true;
    }
  }
  return false;
}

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

void salvar() {
  final arquivo = File("contatos.txt");

  List<String> linhas = [];

  for (int i = 0; i < nomes.length; i++) {
    linhas.add("${nomes[i]};${telefones[i]};${emails[i]}");
  }

  arquivo.writeAsStringSync(linhas.join('\n'));
}

void carregar() {
  final arquivo = File("contatos.txt");

  if (!arquivo.existsSync()) {
    return;
  }

  nomes.clear();
  telefones.clear();
  emails.clear();

  final linhas = arquivo.readAsLinesSync();

  for (final linha in linhas) {
    final dados = linha.split(';');

    nomes.add(dados[0]);
    telefones.add(dados[1]);
    emails.add(dados[2]);
  }
}
