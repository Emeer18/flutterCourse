import 'dart:io';
import '../entities/contato_empresarial.dart';
import '../entities/contato.dart';
import '../entities/contato_pessoal.dart';
import '../utils/Confs.dart';

class ValidaContato {
  Utils utils = Utils();
  final List<Contato> contatos;

  ValidaContato({required this.contatos});

  String validaNome(String? text) {
    while (true) {
      stdout.writeln(text);

      String? input = stdin.readLineSync()!;
      if (input.isNotEmpty && !input.contains(';') && !nomeDuplicado(input)) {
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
      utils.limparConsole();
      stdout.writeln("Nenhum contato encontrado.\n");
      utils.optionsMenu();
    } else {
      stdout.writeln("Contatos : $quantia\n");
      utils.optionsMenu();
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

  String validaCpfFormat() {
    final regex = RegExp(r'^\d{3}\.\d{3}\.\d{3}-\d{2}$');
    String cpf = stdin.readLineSync()!;
    while (true) {
      if (cpf.isEmpty || !regex.hasMatch(cpf)) {
        stdout.writeln("CPF inválido! Por favor, digite novamente.");
        cpf = stdin.readLineSync()!;
      } else if (cpfDuplicado(cpf)) {
        stdout.writeln("CPF já cadastrado! Por favor, digite novamente.");
        cpf = stdin.readLineSync()!;
      } else {
        break;
      }
    }
    return cpf;
  }

  String validaCnpjFormat() {
    final regex = RegExp(r'^\d{2}\.\d{3}\.\d{3}/\d{4}-\d{2}$');
    String cnpj = stdin.readLineSync()!;
    while (true) {
      if (cnpj.isEmpty || !regex.hasMatch(cnpj)) {
        stdout.writeln("CNPJ inválido! Por favor, digite novamente.");
        cnpj = stdin.readLineSync()!;
      } else if (cnpjDuplicado(cnpj)) {
        stdout.writeln("CNPJ já cadastrado! Por favor, digite novamente.");
        cnpj = stdin.readLineSync()!;
      } else {
        break;
      }
    }
    return cnpj;
  }

  bool cpfDuplicado(String cpf) {
    for (Contato contato in contatos) {
      if (contato is ContatoPessoal && contato.cpf == cpf) {
        return true;
      }
    }
    return false;
  }

  bool cnpjDuplicado(String cnpj) {
    for (Contato contato in contatos) {
      if (contato is ContatoEmpresarial && contato.cnpj == cnpj) {
        return true;
      }
    }
    return false;
  }

  bool nomeDuplicado(String nome) {
    for (Contato contato in contatos) {
      if (contato.nome.toLowerCase() == nome.toLowerCase()) {
        return true;
      }
    }
    return false;
  }

  bool emailDuplicado(String email) {
    for (Contato contato in contatos) {
      if (contato.email.toLowerCase() == email.toLowerCase()) {
        return true;
      }
    }
    return false;
  }

  bool telefoneDuplicado(String telefone) {
    for (Contato contato in contatos) {
      if (contato.telefone == telefone) {
        return true;
      }
    }
    return false;
  }

  int validaEscolha(int quantidade) {
    final regex = RegExp(r'^\d+$');

    while (true) {
      String? input = stdin.readLineSync();
      if (input != null && regex.hasMatch(input) && int.parse(input) > 0) {
        quantidade = int.parse(input);
        break;
      }
      stdout.writeln("Entrada inválida! Por favor, digite um número inteiro.");
    }
    return quantidade;
  }
}
