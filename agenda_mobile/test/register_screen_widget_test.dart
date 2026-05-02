import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:agenda_mobile/views/screens/register_screen.dart';

void main() {
  group('RegisterScreen Functional/Widget Tests', () {
    testWidgets('Should show error messages when fields are empty and button is pressed', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(const MaterialApp(home: RegisterScreen()));

      // Tap the 'Criar' button.
      await tester.tap(find.text('Criar'));
      await tester.pump(); // Rebuild after tap

      // Verify that error messages appear.
      expect(find.text('O e-mail é obrigatório'), findsOneWidget);
      expect(find.text('A senha é obrigatória'), findsNWidgets(2));
      expect(find.text('O nome é obrigatório'), findsOneWidget);
    });

    testWidgets('Should show specific validation error for invalid email', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: RegisterScreen()));

      // Enter invalid email
      await tester.enterText(find.byType(TextFormField).at(1), 'email_invalido');
      
      await tester.tap(find.text('Criar'));
      await tester.pump();

      expect(find.text('Digite um e-mail válido'), findsOneWidget);
    });

    testWidgets('Should show error when passwords do not match', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: RegisterScreen()));

      // Enter name
      await tester.enterText(find.byType(TextFormField).at(0), 'João Silva');
      // Enter email
      await tester.enterText(find.byType(TextFormField).at(1), 'joao@email.com');
      // Enter password
      await tester.enterText(find.byType(TextFormField).at(2), '123456');
      // Enter different confirm password
      await tester.enterText(find.byType(TextFormField).at(3), '654321');

      await tester.tap(find.text('Criar'));
      await tester.pump();

      expect(find.text('As senhas não coincidem'), findsOneWidget);
    });
  });
}
