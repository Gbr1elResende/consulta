import 'package:flutter/material.dart';
import 'veiculo_widget.dart';

/// A classe `CaminhaoWidget` representa visualmente um caminhão na interface do app.
/// 
/// Esta classe HERDA de `VeiculoWidget`, o que significa que ela utiliza todas as propriedades
/// comuns definidas na classe abstrata (como `nome`, `preco`, `descricao`, `imagemUrl`, `onTap`)
/// e adiciona propriedades específicas de um caminhão, como `cargaMaxima` e `eixos`.
class CaminhaoWidget extends VeiculoWidget {
  /// Capacidade máxima de carga do caminhão (em toneladas, por exemplo).
  final double cargaMaxima;

  /// Quantidade de eixos do caminhão.
  final int eixos;

  /// Construtor do `CaminhaoWidget`.
  ///
  /// Utiliza `super` para repassar os parâmetros comuns à classe base (`VeiculoWidget`),
  /// e define os atributos específicos `cargaMaxima` e `eixos`.
  const CaminhaoWidget({
    required super.nome,
    required super.preco,
    required super.descricao,
    required super.imagemUrl,
    required super.onTap,
    required this.cargaMaxima,
    required this.eixos,
    super.key,
  });

  /// Método que constrói o widget visual (interface) do caminhão.
  /// 
  /// Retorna um `Container` estilizado com uma `Row` contendo a imagem do caminhão
  /// e suas informações básicas (nome e número de eixos + preço).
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
                height: 160, // Altura maior para melhor visualização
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
                  Text('$eixos - R\$ ${preco.toStringAsFixed(2)}'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
