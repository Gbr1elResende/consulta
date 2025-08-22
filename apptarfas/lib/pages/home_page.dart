import 'package:flutter/material.dart';
import '../models/tarefa.dart';
import '../widgets/tarefa_item.dart'; // <- IMPORTAMOS NOSSO NOVO WIDGET

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Tarefa> _tarefas = [];
  final TextEditingController _tarefaController = TextEditingController();

  void _adicionarTarefa() {
    final String textoDigitado = _tarefaController.text;
    if (textoDigitado.isNotEmpty) {
      setState(() {
        _tarefas.add(
          Tarefa(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            titulo: textoDigitado,
          ),
        );
      });
      _tarefaController.clear();
      Navigator.of(context).pop();
    }
  }

  void _alternarStatusTarefa(int index) {
    setState(() {
      _tarefas[index].isConcluida = !_tarefas[index].isConcluida;
    });
  }

  void _removerTarefa(int index) {
    setState(() {
      _tarefas.removeAt(index);
    });
  }

  void _mostrarDialogoNovaTarefa() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Nova Tarefa'),
          content: TextField(
            controller: _tarefaController,
            autofocus: true,
            decoration: const InputDecoration(
              labelText: 'O que você precisa fazer?',
            ),
            onSubmitted: (_) => _adicionarTarefa(),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: _adicionarTarefa,
              child: const Text('Adicionar'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Minha Lista de Tarefas'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: _tarefas.isEmpty
          ? const Center(
              child: Text(
                'Nenhuma tarefa ainda!\nAdicione uma no botão "+".',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            )
          : ListView.builder(
              itemCount: _tarefas.length,
              itemBuilder: (context, index) {
                final tarefa = _tarefas[index];
                // *** A MÁGICA ACONTECE AQUI! ***
                // Em vez de construir um ListTile complexo, agora apenas
                // usamos nosso widget customizado. Fica muito mais limpo!
                return TarefaItem(
                  tarefa: tarefa,
                  onStatusChanged: () => _alternarStatusTarefa(index),
                  onDelete: () => _removerTarefa(index),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _mostrarDialogoNovaTarefa,
        tooltip: 'Adicionar Tarefa',
        child: const Icon(Icons.add),
      ),
    );
  }
}
