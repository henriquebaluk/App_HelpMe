import 'package:flutter_test/flutter_test.dart';
import 'package:helpme_app/providers/requests_provider.dart';
import 'package:helpme_app/models/request_model.dart';

void main() {
  group('RequestsProvider', () {
    late RequestsProvider provider;

    setUp(() {
      provider = RequestsProvider();
      provider.seed();
    });

    test('Seed adiciona itens iniciais', () {
      expect(provider.items.isNotEmpty, true);
    });

    test('Adicionar um novo pedido', () {
      final r = RequestModel(
        id: '99',
        title: 'Teste',
        description: 'Teste descrição',
        category: 'Serviço',
        urgency: 'Baixa',
        distanceKm: 1.2,
        lat: 0,
        lng: 0,
        authorEmail: 'teste@app.com',
      );
      provider.add(r);
      expect(provider.items.contains(r), true);
    });
  });
}
