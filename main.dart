// arquivo: main.dart

import 'dart:io';
import 'gerenciador_de_tarefas.dart';

void main() {
  final gerenciador = GerenciadorDeTarefas();

  while (true) {
    print('\n--- Gerenciador de Tarefas ---');
    print('1. Adicionar Tarefa');
    print('2. Listar Tarefas');
    print('3. Editar Tarefa');
    print('4. Excluir Tarefa');
    print('5. Marcar/Desmarcar como Concluída');
    print('0. Sair');
    stdout.write('Escolha uma opção: ');

    final opcao = stdin.readLineSync();

    switch (opcao) {
      case '1':
        stdout.write('Digite o título da tarefa: ');
        final titulo = stdin.readLineSync() ?? '';
        stdout.write('Digite a descrição (opcional): ');
        final descricao = stdin.readLineSync();
        if (titulo.isNotEmpty) {
          gerenciador.adicionarTarefa(titulo, descricao: descricao);
        } else {
          print('\n❌ Título não pode ser vazio.');
        }
        break;
      case '2':
        gerenciador.listarTarefas();
        break;
      case '3':
        stdout.write('Digite o ID da tarefa para editar: ');
        final idStr = stdin.readLineSync();
        final id = int.tryParse(idStr ?? '');
        if (id != null) {
          stdout.write('Digite o novo título (deixe em branco para não alterar): ');
          final novoTitulo = stdin.readLineSync();
          stdout.write('Digite a nova descrição (deixe em branco para não alterar): ');
          final novaDescricao = stdin.readLineSync();
          gerenciador.editarTarefa(id, novoTitulo: novoTitulo, novaDescricao: novaDescricao);
        } else {
          print('\n❌ ID inválido.');
        }
        break;
      case '4':
        stdout.write('Digite o ID da tarefa para excluir: ');
        final idStr = stdin.readLineSync();
        final id = int.tryParse(idStr ?? '');
        if (id != null) {
          gerenciador.excluirTarefa(id);
        } else {
          print('\n❌ ID inválido.');
        }
        break;
      case '5':
        stdout.write('Digite o ID da tarefa para alterar o status: ');
        final idStr = stdin.readLineSync();
        final id = int.tryParse(idStr ?? '');
        if (id != null) {
          gerenciador.alternarStatusTarefa(id);
        } else {
          print('\n❌ ID inválido.');
        }
        break;
      case '0':
        print('\n👋 Até logo!');
        return;
      default:
        print('\n❌ Opção inválida. Tente novamente.');
    }
  }
}