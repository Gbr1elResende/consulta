import 'package:flutter/material.dart';
import '../widgets/financiamento_calculadora.dart';

/// A classe `DetalhesPage` representa a tela de detalhes de um veículo selecionado.
///
/// Essa classe HERDA de `StatelessWidget`, indicando que ela é um widget imutável
/// e construído com base apenas nas propriedades fornecidas.
///
/// Ela é responsável por exibir as informações completas de um veículo, incluindo:
/// - Imagem
/// - Nome
/// - Descrição
/// - E a calculadora de financiamento
class DetalhesPage extends StatelessWidget {
  /// Nome do veículo exibido no título da AppBar e no conteúdo.
  final String nome;

  /// Preço do veículo, utilizado pela calculadora de financiamento.
  final double preco;

  /// Descrição textual com detalhes adicionais do veículo.
  final String descricao;

  /// URL da imagem que será exibida no topo da página.
  final String imagemUrl;

  /// Construtor da `DetalhesPage`.
  ///
  /// Recebe os dados do veículo como parâmetros obrigatórios e os armazena em propriedades.
  const DetalhesPage({
    required this.nome,
    required this.preco,
    required this.descricao,
    required this.imagemUrl,
    super.key,
  });

  /// Método `build` responsável por montar a interface da tela.
  ///
  /// Usa `SingleChildScrollView` para evitar overflow e permitir rolagem.
  /// Exibe a imagem, nome, descrição e o widget `FinanciamentoCalculadora` com o preço.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(nome)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(imagemUrl),
            const SizedBox(height: 10),
            Text(
              nome,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(descricao),
            const SizedBox(height: 20),
            // Widget personalizado que realiza a simulação de financiamento
            FinanciamentoCalculadora(preco: preco),
          ],
        ),
      ),
    );
  }
}
