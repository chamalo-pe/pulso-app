import 'package:chamalo_app/app/app.dart';
import 'package:chamalo_app/features/auth/data/login_api.dart';
import 'package:chamalo_app/features/auth/domain/login_identity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('opens directly on the Pulso login with QR disabled', (
    tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: ChamaloApp()));
    await tester.pumpAndSettle();

    expect(find.text('Bienvenido'), findsOneWidget);
    expect(find.text('Correo electrónico'), findsOneWidget);
    expect(find.text('Contraseña'), findsOneWidget);
    expect(find.text('Iniciar sesión'), findsOneWidget);
    final qr = tester.widget<OutlinedButton>(
      find.widgetWithText(OutlinedButton, 'Iniciar sesión por QR'),
    );
    expect(qr.onPressed, isNull);
  });

  testWidgets('shows validation messages for empty credentials', (
    tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: ChamaloApp()));
    await tester.pumpAndSettle();

    final submit = find.text('Iniciar sesión');
    await tester.ensureVisible(submit);
    await tester.tap(submit);
    await tester.pumpAndSettle();

    expect(find.text('Ingresa tu correo.'), findsOneWidget);
    expect(find.text('Ingresa tu contraseña.'), findsOneWidget);
  });

  testWidgets('keeps the account without access on the login', (tester) async {
    final api = _LoginApiStub([]);
    await _submitLogin(tester, api);
    expect(api.submitted, ('user@example.test', 'test password'));
    expect(
      find.text('Tu cuenta no tiene un acceso habilitado.'),
      findsOneWidget,
    );
    expect(find.text('Inicio'), findsNothing);
  });

  testWidgets('skips both selectors for a single location and role', (
    tester,
  ) async {
    await _submitLogin(tester, _LoginApiStub([_singleRoleLocation]));
    expect(find.text('Inicio'), findsOneWidget);
    expect(find.text('Hola, Persona'), findsOneWidget);
    expect(find.text('Gym Central'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('asks for a role when the sole location allows both', (
    tester,
  ) async {
    await _submitLogin(tester, _LoginApiStub([_dualRoleLocation]));
    expect(find.text('¿Cómo quieres ingresar?'), findsOneWidget);
    expect(find.text('¿Dónde estás?'), findsNothing);
    await tester.tap(find.text('Socio'));
    await tester.pumpAndSettle();
    expect(find.text('Inicio'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('chooses the location before choosing an available role', (
    tester,
  ) async {
    await _submitLogin(
      tester,
      _LoginApiStub([_singleRoleLocation, _dualRoleLocation]),
    );
    expect(find.text('¿Dónde estás?'), findsOneWidget);
    expect(find.text('Gym Central'), findsOneWidget);
    await tester.tap(find.text('Gym Norte · San Martín'));
    await tester.pumpAndSettle();

    expect(find.text('¿Cómo quieres ingresar?'), findsOneWidget);
    await tester.tap(find.text('Entrenador'));
    await tester.pumpAndSettle();
    expect(find.text('Inicio del entrenador'), findsOneWidget);
    expect(find.text('Membresía'), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}

const _singleRoleLocation = LoginLocation(
  gymId: 1,
  gymName: 'Gym Central',
  roles: [LoginRole.member],
);

const _dualRoleLocation = LoginLocation(
  gymId: 2,
  gymName: 'Gym Norte',
  branchId: 3,
  branchName: 'San Martín',
  roles: [LoginRole.member, LoginRole.trainer],
);

Future<void> _submitLogin(WidgetTester tester, _LoginApiStub api) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [loginApiProvider.overrideWithValue(api)],
      child: const ChamaloApp(),
    ),
  );
  await tester.pumpAndSettle();

  final fields = find.byType(TextFormField);
  await tester.enterText(fields.at(0), ' user@example.test ');
  await tester.enterText(fields.at(1), 'test password');
  final submit = find.text('Iniciar sesión');
  await tester.ensureVisible(submit);
  await tester.tap(submit);
  await tester.pumpAndSettle();
}

class _LoginApiStub extends LoginApi {
  _LoginApiStub(this.locations) : super('');

  final List<LoginLocation> locations;
  (String, String)? submitted;

  @override
  Future<LoginIdentity> signIn({
    required String email,
    required String password,
  }) async {
    submitted = (email, password);
    return LoginIdentity(
      userId: 1,
      firstName: 'Persona',
      token: 'test-token',
      expiresAt: DateTime.now().add(const Duration(minutes: 5)),
      locations: locations,
    );
  }
}
