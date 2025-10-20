// arquivo: gerenciador_de_tarefas.dart

import 'tarefa.dart';

class GerenciadorDeTarefas {
  final List<Tarefa> _tarefas = [];
  int _proximoId = 1;

  // Método para criar uma nova tarefa
  void adicionarTarefa(String titulo, {String? descricao}) {
    final novaTarefa = Tarefa(
      id: _proximoId++,
      titulo: titulo,
      descricao: descricao,
    );
    _tarefas.add(novaTarefa);
    print('\n✅ Tarefa "$titulo" adicionada com sucesso!');
  }

  // Método para listar todas as tarefas
  void listarTarefas() {
    if (_tarefas.isEmpty) {
      print('\nℹ️ Nenhuma tarefa na lista.');
      return;
    }
    print('\n--- Sua Lista de Tarefas ---');
    for (var tarefa in _tarefas) {
      print(tarefa);
    }
    print('--------------------------');
  }

  // Método privado para encontrar uma tarefa pelo ID
  Tarefa? _encontrarTarefaPorId(int id) {
    try {
      return _tarefas.firstWhere((tarefa) => tarefa.id == id);
    } catch (e) {
      return null;
    }
  }

  // Método para editar uma tarefa existente
  void editarTarefa(int id, {String? novoTitulo, String? novaDescricao}) {
    final tarefa = _encontrarTarefaPorId(id);
    if (tarefa == null) {
      print('\n❌ Erro: Tarefa com ID $id não encontrada.');
      return;
    }

    if (novoTitulo != null && novoTitulo.isNotEmpty) {
      tarefa.titulo = novoTitulo;
    }
    if (novaDescricao != null) {
      tarefa.descricao = novaDescricao;
    }
    print('\n✅ Tarefa ID $id atualizada com sucesso!');
  }

  // Método para excluir uma tarefa
  void excluirTarefa(int id) {
    final tarefa = _encontrarTarefaPorId(id);
    if (tarefa == null) {
      print('\n❌ Erro: Tarefa com ID $id não encontrada.');
      return;
    }
    _tarefas.remove(tarefa);
    print('\n✅ Tarefa "${tarefa.titulo}" excluída com sucesso!');
  }

  // Método para marcar/desmarcar uma tarefa como finalizada
  void alternarStatusTarefa(int id) {
    final tarefa = _encontrarTarefaPorId(id);
    if (tarefa == null) {
      print('\n❌ Erro: Tarefa com ID $id não encontrada.');
      return;
    }
    tarefa.finalizada = !tarefa.finalizada;
    String novoStatus = tarefa.finalizada ? 'Concluída' : 'Pendente';
    print('\n✅ Status da tarefa "${tarefa.titulo}" alterado para: $novoStatus');
  }
}