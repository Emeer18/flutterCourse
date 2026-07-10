import 'dart:io';
import '../../agenda.dart';
import '../Utils/Confs.dart';
import '../entities/contato.dart';
import '../entities/contato_empresarial.dart';
import '../entities/contato_pessoal.dart';
import '../Validators/valida_Contato.dart';

void main() {
  String optionMenu = "";
  final regex = RegExp(r'^\d+$');
  Agenda agenda = Agenda();
  Utils utils = Utils();
  int tipoContato = 0;

  stdout.writeln("Bem-vindo ao sistema de contatos!");

  stdout.writeln("Digite a opção desejada");
  agenda.utils.optionsMenu();

  while (optionMenu != "7") {
    optionMenu = stdin.readLineSync()!;

    switch (optionMenu) {
      case "1":
        agenda.utils.limparConsole();

        stdout.writeln("Informe o tipo de contato que deseja cadastrar:");
        stdout.writeln("1 - Pessoal");
        stdout.writeln("2 - Empresarial");

        tipoContato = agenda.validations.validaEscolha(tipoContato);

        stdout.writeln("Digite a quantia de contatos que deseja cadastrar:");

        int quantidade = 0;

        quantidade = agenda.validations.validaEscolha(quantidade);

        if (tipoContato == 1) {
          agenda.cadastrarContatoPessoal(quantidade);
        } else {
          agenda.cadastrarContatoEmpresarial(quantidade);
        }
        break;

      case "2":
        {
          utils.limparConsole();
          agenda.listarContatos();
          agenda.validations.temContato(agenda.quantidadeContatos);
          break;
        }

      case "3":
        {
          utils.limparConsole();
          stdout.writeln("Digite o nome do contato que deseja buscar:");

          stdout.writeln("Contatos : \n");
          int encontrados = 0;
          encontrados = agenda.buscarContatos(encontrados);
          agenda.validations.temContato(encontrados);
        }

      case "4":
        {
          stdout.writeln("Digite o Id do contato que deseja deletar:");
          int id = int.parse(stdin.readLineSync()!);
          agenda.deletarContato(id);

          break;
        }

      case "5":
        {
          utils.limparConsole();
          stdout.writeln("Digite o Id do contato que deseja atualizar:");
          int id = int.parse(stdin.readLineSync()!);
          agenda.atualizarContato(id);
          break;
        }

      case "6":
        {
          utils.limparConsole();
          stdout.writeln("Logs:\n");
          agenda.informLogs();
          stdout.writeln('');
          utils.optionsMenu();
          break;
        }

      case "7":
        {
          utils.limparConsole();
          print("Saindo do sistema.");
          break;
        }

      default:
        {
          utils.limparConsole();
          stdout.writeln("Opção inválida!");
          utils.optionsMenu();
          continue;
        }
    }
  }
}
