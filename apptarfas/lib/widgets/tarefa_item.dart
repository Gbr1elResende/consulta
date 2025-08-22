import 'package:flutter/material.dart';
import '../models/tarefa.dart';

class TarefaItem extends StatelessWidget {
  final Tarefa tarefa;
  // Usamos 'VoidCallback' para funções que não recebem parâmetros.
  final VoidCallback onStatusChanged;
  final VoidCallback onDelete;

  const TarefaItem({
    super.key,
    required this.tarefa,
    required this.onStatusChanged,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    // A lógica do ListTile que estava na home_page agora está aqui.
    return ListTile(
      leading: Checkbox(
        value: tarefa.isConcluida,
        // Quando o checkbox é clicado, ele chama a função que foi passada
        // pelo widget "pai" (a HomePage).
        onChanged: (_) => onStatusChanged(),
      ),
      title: Text(
        tarefa.titulo,
        style: TextStyle(
          decoration: tarefa.isConcluida
              ? TextDecoration.lineThrough
              : TextDecoration.none,
          color: tarefa.isConcluida ? Colors.grey : Colors.black,
        ),
      ),
      trailing: IconButton(
        icon: const Icon(Icons.delete, color: Colors.red),
        // O mesmo acontece com o botão de deletar.
        onPressed: onDelete,
      ),
    );
  }
}
