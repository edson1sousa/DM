// arquivo: tarefa.dart

class Tarefa {
  int id;
  String titulo;
  String? descricao; // Descrição pode ser nula
  bool finalizada;

  Tarefa({
    required this.id,
    required this.titulo,
    this.descricao,
    this.finalizada = false, // Por padrão, uma nova tarefa não está finalizada
  });

  // Um método para facilitar a exibição da tarefa
  @override
  String toString() {
    String status = finalizada ? 'Concluída' : 'Pendente';
    String desc = descricao?.isNotEmpty == true ? '\n    Descrição: $descricao' : '';
    return '  [$id] - $titulo ($status)$desc';
  }
}