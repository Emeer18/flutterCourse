abstract class Contato {
  String _nome;
  String _email;
  String _telefone;

  imprimirDetalhes();

  Contato({
    required String nome,
    required String email,
    required String telefone,
  }) : _nome = nome,
       _email = email,
       _telefone = telefone;

  get nome => _nome;
  get email => _email;
  get telefone => _telefone;
  set nome(String nome) => _nome = nome;
  set email(String email) => _email = email;
  set telefone(String telefone) => _telefone = telefone;
}
