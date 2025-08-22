import 'package:flutter/material.dart';
import 'pages/home_page.dart';

/// Ponto de entrada da aplicação Flutter.
///
/// A função main chama [runApp] passando o widget raiz da aplicação,
/// que neste caso é uma instância da classe [MeuApp].
void main() {
  runApp(const MeuApp());
}

/// Widget raiz da aplicação.
///
/// Essa classe herda de [StatelessWidget], indicando que não mantém estado interno.
/// Ela configura o tema geral do app e define qual será a página inicial exibida.
///
/// Herança aplicada:
/// - Estende [StatelessWidget], que é a base para widgets imutáveis no Flutter.
///   Isso permite construir a interface de forma declarativa e eficiente.
class MeuApp extends StatelessWidget {
  /// Construtor padrão que aceita uma chave opcional para identificar o widget na árvore.
  const MeuApp({super.key});

  /// Método obrigatório sobrescrito de [StatelessWidget].
  ///
  /// Constroi o widget que representa a aplicação.
  /// Retorna um [MaterialApp], que configura título, tema e tela inicial ([home]).
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Simulador de Financiamento', // Título do app (usado pelo SO em listas e histórico)
      theme: ThemeData(primarySwatch: Colors.blue), // Define tema padrão (azul)
      home: const HomePage(), // Tela inicial que será exibida ao abrir o app
    );
  }
}
