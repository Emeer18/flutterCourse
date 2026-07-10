import 'dart:io';
import 'flutter/entities/contato.dart';
import 'flutter/repository/contato_repository.dart';
import 'logs.dart';
import 'flutter/utils/Confs.dart';
import 'flutter/entities/contato_pessoal.dart';
import 'flutter/entities/contato_empresarial.dart';
import 'flutter/Validators/valida_Contato.dart';

class Agenda {
  List<Contato> _contatos = [];
  Logs _logs = Logs();
  Utils utils = Utils();
  late final ValidaContato validations;
  late final ContatoRepository contatoRepository;
  int get quantidadeContatos => _contatos.length;

  Agenda() {
    validations = ValidaContato(contatos: _contatos);
    contatoRepository = ContatoRepository(contatos: _contatos);
  }

  void cadastrarContatoPessoal(int quantidade) {
    for (int i = 0; i < quantidade; i++) {
      utils.limparConsole();
      stdout.writeln("Contato ${i + 1}");

      String nome = validations.validaNome('Nome:');
      stdout.writeln("Telefone:");
      String telefone = validations.validaTelefoneFormat();
      stdout.writeln("Email:");
      String email = validations.validaEmailFormat();
      stdout.writeln("Cpf");
      String cpf = validations.validaCpfFormat();

      _contatos.add(
        ContatoPessoal(nome: nome, email: email, telefone: telefone, cpf: cpf),
      );

      utils.limparConsole();
      stdout.writeln("Contato cadastrado com sucesso!");
      _logs.logs("Cadastrou", nome, logType: LogType.criar);
      _logs.resumeLogs.add(LogType.criar);
      utils.optionsMenu();
      contatoRepository.salvar();
    }
  }

  void cadastrarContatoEmpresarial(int quantidade) {
    for (int i = 0; i < quantidade; i++) {
      utils.limparConsole();
      stdout.writeln("Contato ${i + 1}");

      String nome = validations.validaNome('Nome:');
      stdout.writeln("Telefone:");
      String telefone = validations.validaTelefoneFormat();
      stdout.writeln("Email:");
      String email = validations.validaEmailFormat();
      String cnpj = validations.validaCnpjFormat();

      _contatos.add(
        ContatoEmpresarial(
          nome: nome,
          email: email,
          telefone: telefone,
          cnpj: cnpj,
        ),
      );

      utils.limparConsole();
      stdout.writeln("Contato cadastrado com sucesso!");
      _logs.logs("Cadastrou", nome, logType: LogType.criar);
      _logs.resumeLogs.add(LogType.criar);
      utils.optionsMenu();
      contatoRepository.salvar();
    }
  }

  void deletarContato(int id) {
    if (id > 0 && id <= _contatos.length) {
      stdout.writeln(
        "Você tem certeza que deseja deletar o contato ${_contatos[id - 1].nome}? (s/n)",
      );
      String? confirmacao = stdin.readLineSync();
      if (confirmacao == "s" || confirmacao == "S") {
        int index = id - 1;

        utils.limparConsole();
        stdout.writeln("Contato deletado com sucesso!\n");
        _logs.logs("Deletou", _contatos[index].nome, logType: LogType.deletar);
        _logs.resumeLogs.add(LogType.deletar);
        _contatos.removeAt(index);
        contatoRepository.salvar();
        utils.optionsMenu();
      } else {
        utils.limparConsole();
        stdout.writeln("Operação cancelada. Nenhum contato foi deletado.\n");
        utils.optionsMenu();
      }
    } else {
      utils.limparConsole();
      stdout.writeln("Id inválido! Nenhum contato foi deletado.\n");
      utils.optionsMenu();
    }
  }

  void atualizarContato(int id) {
    if (id > 0 && id <= _contatos.length) {
      int index = id - 1;
      String? cpf = '';
      String? cnpj = '';
      Contato contato = _contatos[index];
      utils.limparConsole();
      stdout.writeln("Atualizando contato ${id}:");
      String nome = validations.validaNome('Nome:');
      stdout.writeln("Telefone:");
      String telefone = validations.validaTelefoneFormat();
      stdout.writeln("Email:");
      String email = validations.validaEmailFormat();
      if (contato is ContatoPessoal) {
        stdout.writeln("Cpf:");
        cpf = validations.validaCpfFormat();
      } else if (contato is ContatoEmpresarial) {
        stdout.writeln("Cnpj:");
        cnpj = validations.validaCpfFormat();
      }

      _contatos[index].nome = nome;
      _contatos[index].telefone = telefone;
      _contatos[index].email = email;
      if (contato is ContatoPessoal) {
        contato.cpf = cpf;
      } else if (contato is ContatoEmpresarial) {
        contato.cnpj = cnpj;
      }

      utils.limparConsole();
      stdout.writeln("Contato atualizado com sucesso!\n");
      _logs.logs("Atualizou", nome, logType: LogType.atualizar);
      utils.optionsMenu();
      _logs.resumeLogs.add(LogType.atualizar);
      contatoRepository.salvar();
    } else {
      utils.limparConsole();
      stdout.writeln("Id inválido! Nenhum contato foi atualizado.\n");
      utils.optionsMenu();
    }
  }

  void informLogs() {
    int countCriar = 0;
    int countDeletar = 0;
    int countAtualizar = 0;

    for (int i = 0; i < _logs.logsList.length; i++) {
      stdout.writeln(_logs.logsList[i]);
    }

    for (LogType log in _logs.resumeLogs) {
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

  void listarContatos() {
    for (Contato c in _contatos) {
      c.imprimirDetalhes();
      print("------------------------");
    }
  }

  int buscarContatos(int encontrados) {
    String? nomeBusca = stdin.readLineSync();
    for (int i = 0; i < quantidadeContatos; i++) {
      if (_contatos[i].nome.toLowerCase().contains(nomeBusca!.toLowerCase())) {
        Contato contato = _contatos[i];
        contato.imprimirDetalhes();
        encontrados++;
      }
    }
    return encontrados;
  }
}
