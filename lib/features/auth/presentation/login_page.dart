import 'dart:math' as math;

import 'package:chamalo_app/app/router/app_routes.dart';
import 'package:chamalo_app/features/auth/application/session_controller.dart';
import 'package:chamalo_app/features/auth/data/login_api.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

const _background = Color(0xFF0B0B0D);
const _panel = Color(0xFF171719);
const _outline = Color(0xFF343437);
const _text = Color(0xFFF8F8F8);
const _muted = Color(0xFFC2C2C6);
const _red = Color(0xFFFF433E);

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _submitting = false;
  String? _status;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_submitting || !_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    setState(() {
      _submitting = true;
      _status = null;
    });

    try {
      final identity = await ref
          .read(loginApiProvider)
          .signIn(email: _email.text.trim(), password: _password.text);
      if (!mounted) return;
      _password.clear();
      if (!ref.read(sessionControllerProvider.notifier).signIn(identity)) {
        setState(() => _status = 'Tu cuenta no tiene un acceso habilitado.');
      }
    } on LoginException catch (error) {
      if (!mounted) return;
      setState(() => _status = error.message);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Theme(
        data: ThemeData.dark(useMaterial3: true),
        child: Scaffold(
          backgroundColor: _background,
          body: SafeArea(
            top: false,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 540),
                child: LayoutBuilder(
                  builder: (context, constraints) => SingleChildScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            children: [
                              _GymHeader(
                                height: (size.height * .29).clamp(175.0, 310.0),
                              ),
                              const _PulsoWordmark(),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: math.min(30, size.width * .07),
                                ),
                                child: _buildForm(),
                              ),
                            ],
                          ),
                          const Padding(
                            padding: EdgeInsets.fromLTRB(16, 22, 16, 16),
                            child: Text(
                              'PULSO v1.0.0',
                              style: TextStyle(
                                color: Color(0xFF95959B),
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildForm() {
    return Form(
      key: _formKey,
      child: AutofillGroup(
        onDisposeAction: AutofillContextAction.cancel,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 21),
            const Text(
              'Bienvenido',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: _text,
                fontSize: 30,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'Ingresa tus credenciales para acceder.',
              textAlign: TextAlign.center,
              style: TextStyle(color: _muted, fontSize: 15),
            ),
            const SizedBox(height: 24),
            TextFormField(
              controller: _email,
              enabled: !_submitting,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.username],
              autocorrect: false,
              decoration: _decoration(
                'Correo electrónico',
                Icons.badge_outlined,
              ),
              validator: (value) {
                final email = value?.trim() ?? '';
                if (email.isEmpty) return 'Ingresa tu correo.';
                if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
                  return 'Ingresa un correo válido.';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _password,
              enabled: !_submitting,
              obscureText: true,
              enableSuggestions: false,
              autocorrect: false,
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.password],
              decoration: _decoration('Contraseña', Icons.lock_outline_rounded),
              validator: (value) =>
                  (value?.isEmpty ?? true) ? 'Ingresa tu contraseña.' : null,
              onFieldSubmitted: (_) => _submit(),
            ),
            if (_status case final status?)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Semantics(
                  liveRegion: true,
                  child: Text(
                    status,
                    style: const TextStyle(color: Color(0xFFFFA6A3)),
                  ),
                ),
              ),
            const SizedBox(height: 25),
            FilledButton(
              style: FilledButton.styleFrom(
                foregroundColor: _text,
                backgroundColor: const Color(0xFFDF332E),
                disabledBackgroundColor: const Color(0xFF872825),
                minimumSize: const Size.fromHeight(50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(9),
                ),
              ),
              onPressed: _submitting ? null : _submit,
              child: Text(
                _submitting ? 'Iniciando sesión…' : 'Iniciar sesión',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 18),
            const _QrButton(),
            const SizedBox(height: 12),
            TextButton(
              style: TextButton.styleFrom(foregroundColor: _muted),
              onPressed: _submitting
                  ? null
                  : () => context.push(AppRoutes.forgotPassword),
              child: const Text('¿Olvidaste tu contraseña?'),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _decoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: _muted),
      prefixIcon: Icon(icon, size: 22, color: _muted),
      filled: true,
      fillColor: _panel,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      border: _inputBorder(_outline),
      enabledBorder: _inputBorder(_outline),
      focusedBorder: _inputBorder(_red),
    );
  }

  OutlineInputBorder _inputBorder(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(9),
      borderSide: BorderSide(color: color),
    );
  }
}

class _GymHeader extends StatelessWidget {
  const _GymHeader({required this.height});

  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/login_gym.png', fit: BoxFit.cover),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.transparent, _background],
                stops: [0, .57, 1],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PulsoWordmark extends StatelessWidget {
  const _PulsoWordmark();

  @override
  Widget build(BuildContext context) {
    return const Text.rich(
      TextSpan(
        text: 'PUL',
        children: [
          TextSpan(
            text: 'SO',
            style: TextStyle(color: _red),
          ),
          TextSpan(
            text: ' •',
            style: TextStyle(color: _red, fontSize: 32),
          ),
        ],
      ),
      semanticsLabel: 'Pulso',
      style: TextStyle(
        color: _text,
        fontSize: 40,
        height: 1,
        fontWeight: FontWeight.w900,
        letterSpacing: -1.4,
      ),
    );
  }
}

class _QrButton extends StatelessWidget {
  const _QrButton();

  @override
  Widget build(BuildContext context) {
    return Semantics(
      hint: 'Próximamente',
      child: OutlinedButton(
        onPressed: null,
        style: OutlinedButton.styleFrom(
          disabledForegroundColor: _muted,
          disabledBackgroundColor: _panel,
          side: const BorderSide(color: _outline),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
          minimumSize: const Size.fromHeight(56),
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
        ),
        child: const Row(
          children: [
            Icon(
              Icons.qr_code_scanner_rounded,
              color: Color(0xFFD98350),
              size: 30,
            ),
            SizedBox(width: 12),
            SizedBox(height: 28, width: 1, child: ColoredBox(color: _outline)),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                'Iniciar sesión por QR',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
              ),
            ),
            Icon(Icons.chevron_right_rounded, size: 20),
          ],
        ),
      ),
    );
  }
}
