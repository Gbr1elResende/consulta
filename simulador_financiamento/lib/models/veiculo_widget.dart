import 'package:flutter/material.dart';

/// Classe abstrata `VeiculoWidget` que define a estrutura base para qualquer tipo de veículo.
///
/// Esta classe HERDA de `StatelessWidget`, o que permite que seus descendentes sejam widgets
/// reutilizáveis e imutáveis dentro da árvore de widgets do Flutter.
///
/// A intenção desta classe é **fornecer um modelo comum** para todos os veículos,
/// que será estendido por classes concretas como `CarroWidget`, `MotoWidget` e `CaminhaoWidget`.
abstract class VeiculoWidget extends StatelessWidget {
  /// Nome do veículo (ex: "Sedan X", "Moto Y").
  final String nome;

  /// Preço do veículo em reais (ex: 75000.00).
  final double preco;

  /// Descrição do veículo com detalhes adicionais.
  final String descricao;

  /// URL da imagem do veículo (utilizada para exibição na interface).
  final String imagemUrl;

  /// Função a ser executada quando o item for clicado (usada em `GestureDetector`).
  final VoidCallback onTap;

  /// Construtor da classe base `VeiculoWidget`.
  ///
  /// Este construtor é utilizado pelas classes filhas, que passam os dados para cá
  /// utilizando a palavra-chave `super` em seus próprios construtores.
  const VeiculoWidget({
    required this.nome,
    required this.preco,
    required this.descricao,
    required this.imagemUrl,
    required this.onTap,
    Key? key,
  }) : super(key: key);
}
