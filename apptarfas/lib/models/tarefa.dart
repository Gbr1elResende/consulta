class Tarefa {
  final String id;
  final String titulo;
  bool isConcluida;

  Tarefa({
    required this.id,
    required this.titulo,
    this.isConcluida = false,
  });
}