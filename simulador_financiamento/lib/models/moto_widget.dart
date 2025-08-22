import 'package:flutter/material.dart';
import 'veiculo_widget.dart';

/// A classe `MotoWidget` representa visualmente uma moto na interface do app.
///
/// Essa classe HERDA da classe abstrata `VeiculoWidget`, ou seja, ela reutiliza
/// todas as propriedades comuns definidas na base (como `nome`, `preco`, `descricao`, `imagemUrl`, `onTap`)
/// e adiciona duas propriedades específicas de motos: `cilindradas` e `estilo`.
class MotoWidget extends VeiculoWidget {
  /// Cilindradas da moto (ex: 125.0, 600.0).
  final double cilindradas;

  /// Estilo da moto (ex: Esportiva, Scooter, Trail).
  final String estilo;

  /// Construtor da classe `MotoWidget`.
  ///
  /// Os atributos comuns do veículo são passados para o construtor da superclasse `VeiculoWidget` com `super`.
  /// Já os atributos `cilindradas` e `estilo` são específicos da moto.
  const MotoWidget({
    required super.nome,
    required super.preco,
    required super.descricao,
    required super.imagemUrl,
    required super.onTap,
    required this.cilindradas,
    required this.estilo,
    super.key,
  });

  /// Método responsável por construir a interface visual do widget da moto.
  ///
  /// Utiliza `GestureDetector` para tornar o item clicável com a função `onTap` herdada.
  /// Apresenta imagem da moto e informações básicas como nome, estilo e preço.
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                imagemUrl,
                width: 240,
                height: 160, // Altura aumentada para melhor visualização
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nome,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text('$estilo - R\$ ${preco.toStringAsFixed(2)}'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
