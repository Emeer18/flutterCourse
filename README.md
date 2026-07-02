# Agenda de Contatos — Entrega 1

Aplicação de console em Dart para gerenciar contatos.

## Como rodar

```bash id="lsgfwr"
dart run main.dart
```

## O que foi feito

### Nível 1 — CRUD funcional

* Cadastro de contatos.
* Listagem de contatos.
* Busca de contatos por nome.
* Atualização de contatos.
* Remoção de contatos.
* Validação de índice (ID) para atualização e remoção.

### Nível 2 — Robustez e consulta

* Validação de entrada numérica.
* Validação de formato de e-mail.
* Validação de formato de telefone.
* Verificação de nomes duplicados.
* Verificação de e-mails duplicados.
* Verificação de telefones duplicados.
* Busca parcial por nome.
* Tratamento para contatos não encontrados.

### Nível 3 — App completo

* Sistema de logs com data e hora.
* Estatísticas das operações realizadas.
* Persistência de dados em arquivo (`contatos.txt`).
* Carregamento automático dos contatos salvos.
* Utilização de ENUMS para um projeto mais robusto.

## Bônus implementados

* Cadastro de múltiplos contatos em uma única operação.
* Confirmação antes da exclusão de contatos.
* Histórico detalhado de operações.

## Dificuldades e decisões

Todas as validações e operações dentro da mesma classe acaba confundindo no primeiro momento. A organização via POO será excelente para o aprendizado.
