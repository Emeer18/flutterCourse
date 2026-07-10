import 'dart:io';

import 'contato.dart';

class ContatoEmpresarial extends Contato {
  String _cnpj;

  ContatoEmpresarial({
    required super.nome,
    required super.email,
    required super.telefone,
    required String cnpj,
  }) : _cnpj = cnpj;

  get cnpj => _cnpj;
  set cnpj(String cnpj) => _cnpj = cnpj;

  @override
  imprimirDetalhes() {
    stdout.writeln("Nome: ${nome}");
    stdout.writeln("Telefone: ${email}");
    stdout.writeln("Email: ${telefone}");
    stdout.writeln("Cpf: ${_cnpj}");
    print(_cnpj);
  }
}
