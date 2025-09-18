import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_task_calendar/main.dart';

void main() {
  testWidgets('AuthScreen alterna entre Login e Cadastro',
      (WidgetTester tester) async {
    // Constrói o app
    await tester.pumpWidget(const MyApp());

    // -------------------
    // Etapa 1: Tela inicial (Login)
    // -------------------
    expect(find.text('Bem Vindo!'), findsOneWidget);
    expect(find.text('Entrar'), findsOneWidget);
    expect(find.text('Não é cadastrado? Cadastre-se'), findsOneWidget);

    // -------------------
    // Etapa 2: Clica para alternar
    // -------------------
    await tester.tap(find.text('Não é cadastrado? Cadastre-se'));
    await tester.pumpAndSettle(); // aguarda a animação/estado atualizar

    // -------------------
    // Etapa 3: Tela de Cadastro
    // -------------------
    expect(find.text('Crie sua Conta'), findsOneWidget);
    expect(find.text('Cadastrar'), findsOneWidget);
    expect(find.text('Já tem uma conta? Entre'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Nome'),
        findsOneWidget); // campo extra aparece
  });
}
