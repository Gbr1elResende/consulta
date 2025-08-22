import 'package:flutter/material.dart';

/// Widget que representa um componente para simular o financiamento de um veículo.
///
/// Essa classe é um [StatefulWidget] pois mantém estado interno (valores dos campos e resultado do cálculo).
/// Recebe o preço total do veículo via propriedade [preco].
class FinanciamentoCalculadora extends StatefulWidget {
  /// Preço total do veículo que será financiado.
  final double preco;

  /// Construtor com [preco] obrigatório e chave opcional.
  const FinanciamentoCalculadora({required this.preco, super.key});

  /// Cria o estado mutável associado a esse widget.
  @override
  State<FinanciamentoCalculadora> createState() => _FinanciamentoCalculadoraState();
}

/// Estado interno do widget [FinanciamentoCalculadora].
///
/// Responsável por armazenar os valores informados pelo usuário e calcular o valor das parcelas.
class _FinanciamentoCalculadoraState extends State<FinanciamentoCalculadora> {
  /// Controlador para o campo de texto do valor de entrada (entrada inicial do financiamento).
  final entradaController = TextEditingController();

  /// Controlador para o campo de texto do prazo em meses para pagamento.
  final prazoController = TextEditingController();

  /// String que guarda o texto do resultado do cálculo para exibição.
  String resultado = '';

  /// Método que realiza o cálculo do financiamento.
  ///
  /// - Converte os valores digitados em números.
  /// - Calcula o valor financiado subtraindo a entrada do preço total.
  /// - Calcula o valor da parcela mensal, aplicando uma taxa de 2% sobre o valor dividido pelo prazo.
  /// - Atualiza o estado para exibir o resultado formatado na tela.
  void calcular() {
    final entrada = double.tryParse(entradaController.text) ?? 0;
    final prazo = int.tryParse(prazoController.text) ?? 1;

    // Acesso à propriedade 'preco' do widget pai usando 'widget.preco'
    final valorFinanciado = widget.preco - entrada;

    // Valor da parcela mensal com acréscimo de 2%
    final valorParcela = (valorFinanciado / prazo) * 1.02;

    setState(() {
      resultado =
          'Valor financiado: R\$ ${valorFinanciado.toStringAsFixed(2)}\nParcela: R\$ ${valorParcela.toStringAsFixed(2)}';
    });
  }

  /// Método que constrói a interface do widget.
  ///
  /// Retorna uma [Column] com:
  /// - Título
  /// - Campos de texto para entrada e prazo
  /// - Botão para acionar o cálculo
  /// - Texto exibindo o resultado do cálculo
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Simular Financiamento', style: TextStyle(fontSize: 18)),
        TextField(
          controller: entradaController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Valor de entrada'),
        ),
        TextField(
          controller: prazoController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Prazo (meses)'),
        ),
        const SizedBox(height: 10),
        ElevatedButton(onPressed: calcular, child: const Text('Calcular')),
        const SizedBox(height: 10),
        Text(resultado),
      ],
    );
  }
}
