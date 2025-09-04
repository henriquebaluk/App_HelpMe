import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:helpme_app/widgets/molecules/help_card_tile.dart';

void main() {
  testWidgets('Exibe título, descrição e categoria corretamente', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: HelpCardTile(
            title: 'Ajuda Teste',
            description: 'Descrição Teste',
            category: 'Serviço',
            urgency: 'Alta',
            distanceKm: 1.2,
            mine: false, // opcional, mas mantém compatibilidade
            onTap: () {}, // <-- obrigatório
          ),
        ),
      ),
    );

    // Verifica se os textos principais estão visíveis na tela
    expect(find.text('Ajuda Teste'), findsOneWidget);
    expect(find.text('Descrição Teste'), findsOneWidget);
    expect(find.text('Serviço'), findsOneWidget);
  });
}
