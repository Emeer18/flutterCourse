import 'dart:io';

import 'contato.dart';

class ContatoPessoal extends Contato {
  String _cpf;

  ContatoPessoal({
    required super.nome,
    required super.email,
    required super.telefone,
    required String cpf,
  }) : _cpf = cpf;

  get cpf => _cpf;
  set cpf(String cpf) => _cpf = cpf;

  @override
  imprimirDetalhes() {
    stdout.writeln("Nome: ${nome}");
    stdout.writeln("Telefone: ${email}");
    stdout.writeln("Email: ${telefone}");
    stdout.writeln("Cnpj: ${_cpf}");
  }
}
