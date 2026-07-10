import 'dart:io';

import '../entities/contato.dart';
import '../entities/contato_empresarial.dart';
import '../entities/contato_pessoal.dart';

class ContatoRepository {
  final arquivo = File("contatos.txt");

  final List<Contato> contatos;
  ContatoRepository({required this.contatos});

  void salvar() {
    List<String> linhas = [];

    for (int i = 0; i < contatos.length; i++) {
      Contato contato = contatos[i];
      if (contato is ContatoPessoal) {
        linhas.add(
          "P;${contato.nome};${contato.telefone};${contato.email};${contato.cpf}",
        );
      } else if (contato is ContatoEmpresarial) {
        linhas.add(
          "E;${contato.nome};${contato.telefone};${contato.email};${contato.cnpj}",
        );
      }
    }

    arquivo.writeAsStringSync(linhas.join('\n'));
  }

  void carregar() {
    final arquivo = File("contatos.txt");

    if (!arquivo.existsSync()) {
      return;
    }

    contatos.clear();

    final linhas = arquivo.readAsLinesSync();

    for (final linha in linhas) {
      final dados = linha.split(';');

      if (dados[0] == 'P') {
        contatos.add(
          ContatoPessoal(
            nome: dados[1],
            telefone: dados[2],
            email: dados[3],
            cpf: dados[4],
          ),
        );
      } else if (dados[0] == 'E') {
        contatos.add(
          ContatoEmpresarial(
            nome: dados[1],
            telefone: dados[2],
            email: dados[3],
            cnpj: dados[4],
          ),
        );
      }
    }
  }
}
