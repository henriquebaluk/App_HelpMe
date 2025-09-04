import 'package:flutter_test/flutter_test.dart';
import 'package:helpme_app/core/validators.dart';

void main() {
  group('Validações de formulário', () {
    test('Campo obrigatório retorna erro quando vazio', () {
      final result = requiredField('');
      expect(result, isNotNull);
    });

    test('Campo obrigatório retorna null quando preenchido', () {
      final result = requiredField('Texto');
      expect(result, isNull);
    });

    test('Mínimo de caracteres retorna erro se for pequeno', () {
      final result = minLen(10, '123');
      expect(result, isNotNull);
    });

    test('Mínimo de caracteres retorna null se for suficiente', () {
      final result = minLen(5, 'abcdef');
      expect(result, isNull);
    });
  });
}
