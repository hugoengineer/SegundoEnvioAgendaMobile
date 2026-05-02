import 'package:flutter_test/flutter_test.dart';
import 'package:agenda_mobile/utils/validator.dart';

void main() {
  group('Validator Unit Tests', () {
    test('Empty email returns error', () {
      expect(Validator.validateEmail(''), 'O e-mail é obrigatório');
    });

    test('Invalid email returns error', () {
      expect(Validator.validateEmail('invalid-email'), 'Digite um e-mail válido');
    });

    test('Valid email returns null', () {
      expect(Validator.validateEmail('test@example.com'), null);
    });

    test('Short password returns error', () {
      expect(Validator.validatePassword('123'), 'A senha deve ter pelo menos 6 caracteres');
    });

    test('Empty name returns error', () {
      expect(Validator.validateName(''), 'O nome é obrigatório');
    });

    test('Single name returns error', () {
      expect(Validator.validateName('João'), 'Digite seu nome completo');
    });

    test('Full name returns null', () {
      expect(Validator.validateName('João Silva'), null);
    });
  });
}
