import 'package:flutter/material.dart';
import '../models/carro_widget.dart';
import '../models/moto_widget.dart';
import '../models/caminhao_widget.dart';
import 'detalhes_page.dart';

/// Página principal do app que exibe uma lista de veículos disponíveis para financiamento.
/// 
/// Essa página usa o widget [StatelessWidget] pois seu estado não muda.
/// Dentro dela, temos uma lista de widgets que representam veículos específicos (carro, moto, caminhão),
/// que provavelmente herdam de uma classe base comum (como um veículo base) para reutilizar propriedades e comportamentos.
/// 
/// Cada veículo é exibido com nome, preço, descrição e imagem, e ao clicar leva para uma página de detalhes.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Lista de veículos exibidos na página inicial.
    // Cada veículo é um widget especializado:
    // - CarroWidget: representa um carro com atributos como 'portas' e 'tipo'.
    // - MotoWidget: representa uma moto com atributos como 'estilo' e 'cilindradas'.
    // - CaminhaoWidget: representa um caminhão com atributos como 'cargaMaxima' e 'eixos'.
    //
    // Estes widgets herdam de um widget base comum que define propriedades essenciais como nome, preço, descrição, imagem e onTap.
    final veiculos = [
      CarroWidget(
        nome: 'Mercedes-Benz EQE Sedan',
        preco: 560000,
        descricao: 'O futuro da mobilidade chegou com classe.',
        imagemUrl:
            'https://i0.statig.com.br/bancodeimagens/imgalta/7i/1c/1g/7i1c1g6sglrqt4q4pu0m3h596.jpg',
        tipo: 'Sedan',   // Propriedade específica do carro, indicando o tipo de carroceria
        portas: 4,       // Número de portas do carro
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetalhesPage(
              nome: 'Mercedes-Benz EQE Sedan',
              preco: 560000,
              descricao: 'O Mercedes-Benz EQE Sedan é a fusão perfeita entre elegância, potência elétrica e tecnologia de ponta. Com um design arrojado, interior luxuoso e autonomia impressionante, o EQE redefine o que significa dirigir um sedan premium. Sinta o silêncio da eletricidade, com o desempenho de um verdadeiro Mercedes.',
              imagemUrl:
                  'https://i0.statig.com.br/bancodeimagens/imgalta/7i/1c/1g/7i1c1g6sglrqt4q4pu0m3h596.jpg',
            ),
          ),
        ),
      ),
      MotoWidget(
        nome: 'BMW S1000rr',
        preco: 150000,
        descricao: 'Não é uma moto. É um míssil sobre rodas.',
        imagemUrl:
            'https://i0.statig.com.br/bancodeimagens/imgalta/ce/9d/d3/ce9dd3s5ov79r6b5hx0bi7r2s.jpg',
        estilo: 'Esportiva',   // Propriedade específica da moto, indicando o estilo da moto
        cilindradas: 1000,     // Capacidade do motor em cilindradas
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetalhesPage(
              nome: 'BMW S1000rr',
              preco: 150000,
              descricao: 'A BMW S1000RR foi feita para desafiar limites — da pista para as ruas, ela entrega uma performance brutal com precisão cirúrgica. Com 210 cv de pura adrenalina, tecnologia de corrida embarcada e um visual agressivo, ela não pede passagem ela domina o caminho. Para quem não aceita menos que o extraordinário.',
              imagemUrl:
                  'https://i0.statig.com.br/bancodeimagens/imgalta/ce/9d/d3/ce9dd3s5ov79r6b5hx0bi7r2s.jpg',
            ),
          ),
        ),
      ),
      CaminhaoWidget(
        nome: 'VW Meteor Optimus',
        preco: 1000000,
        descricao: 'Força bruta com inteligência alemã.',
        imagemUrl:
            'https://i0.statig.com.br/bancodeimagens/cu/vo/e1/cuvoe157950su2p2t0b5470w6.jpg',
        cargaMaxima: 74,   // Propriedade específica do caminhão: carga máxima em toneladas
        eixos: 3,          // Número de eixos do caminhão, importante para capacidade e regulamentação
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetalhesPage(
              nome: 'VW Meteor Optimus',
              preco: 1000000,
              descricao: 'O VW Meteor é mais do que um caminhão — é uma máquina feita para liderar estradas. Com potência colossal, conforto surpreendente e um design imponente, ele une robustez e sofisticação como nenhum outro. Seja qual for o destino, o Meteor leva você além.',
              imagemUrl:
                  'https://i0.statig.com.br/bancodeimagens/cu/vo/e1/cuvoe157950su2p2t0b5470w6.jpg',
            ),
          ),
        ),
      ),
    ];

    // Scaffold é o layout base da tela, com AppBar e o corpo contendo a lista de veículos.
    return Scaffold(
      appBar: AppBar(title: const Text('Veículos para Financiamento')),
      body: ListView(children: veiculos), // Lista vertical dos veículos para o usuário selecionar
    );
  }
}
