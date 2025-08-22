import 'package:flutter/material.dart';
import 'veiculo_widget.dart';

/// A classe `CarroWidget` representa visualmente um carro na interface do app.
///
/// Esta classe HERDA da classe abstrata `VeiculoWidget`, o que significa que ela
/// reutiliza as propriedades comuns definidas na base (como `nome`, `preco`, `descricao`, `imagemUrl`, `onTap`)
/// e adiciona duas propriedades específicas de carros: `portas` e `tipo`.
class CarroWidget extends VeiculoWidget {
  /// Quantidade de portas do carro (ex: 2 ou 4).
  final int portas;

  /// Tipo do carro (ex: Sedan, SUV, Hatch).
  final String tipo;

  /// Construtor da classe `CarroWidget`.
  ///
  /// Os parâmetros `nome`, `preco`, `descricao`, `imagemUrl` e `onTap` são passados
  /// para o construtor da classe pai (`VeiculoWidget`) usando `super`.
  /// As propriedades `portas` e `tipo` são específicas desta classe.
  const CarroWidget({
    required super.nome,
    required super.preco,
    required super.descricao,
    required super.imagemUrl,
    required super.onTap,
    required this.portas,
    required this.tipo,
    super.key,
  });

  /// Método que constrói o widget visual para o carro.
  ///
  /// Cria um container com imagem, nome e informações resumidas do carro.
  /// O widget é clicável graças ao `GestureDetector`, utilizando a função `onTap` da classe base.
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
                  Text('$tipo - R\$ ${preco.toStringAsFixed(2)}'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
