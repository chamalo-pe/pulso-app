import 'package:chamalo_app/app/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('renders the initial Chamalo screen', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: ChamaloApp()));

    expect(find.text('Chamalo'), findsOneWidget);
    expect(find.text('Bienvenido,'), findsOneWidget);
    expect(find.text('Entrena, mide y mejora cada día'), findsOneWidget);
    expect(find.text('Empezar'), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsNothing);
  });

  testWidgets('reveals login panel after CTA tap', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: ChamaloApp()));

    await tester.tap(find.text('Empezar'));
    await tester.pumpAndSettle();

    expect(find.text('Inicia sesión'), findsOneWidget);
    expect(find.text('Correo'), findsOneWidget);
    expect(find.text('Contraseña'), findsOneWidget);
    expect(find.text('Entrar'), findsOneWidget);
  });

  testWidgets('mock login opens the home page', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: ChamaloApp()));

    await tester.tap(find.text('Empezar'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Entrar'));
    await tester.pumpAndSettle();

    expect(find.text('Inicio'), findsOneWidget);
    expect(find.text('Entrenamiento de hoy'), findsOneWidget);
    expect(find.text('Membresía'), findsOneWidget);
  });
}
