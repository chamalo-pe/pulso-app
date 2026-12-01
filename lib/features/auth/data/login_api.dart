import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:chamalo_app/features/auth/domain/login_identity.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final loginApiProvider = Provider<LoginApi>((ref) {
  return const LoginApi(String.fromEnvironment('PULSO_API_BASE_URL'));
});

class LoginException implements Exception {
  const LoginException(this.message);

  final String message;
}

class LoginApi {
  const LoginApi(this.baseUrl);

  final String baseUrl;

  static const _timeout = Duration(seconds: 15);
  static const _unavailable = LoginException(
    'No se pudo conectar con Pulso. Intenta de nuevo.',
  );
  static const _invalidResponse = LoginException(
    'Pulso devolvió una respuesta inesperada. Intenta de nuevo.',
  );

  Future<LoginIdentity> signIn({
    required String email,
    required String password,
  }) async {
    final base = Uri.tryParse(baseUrl);
    if (base == null || !_isAllowedBaseUrl(base)) {
      throw const LoginException('Falta configurar la conexión con Pulso.');
    }

    final client = HttpClient()..connectionTimeout = _timeout;
    try {
      final endpoint = base.replace(
        pathSegments: [
          ...base.pathSegments.where((segment) => segment.isNotEmpty),
          'api',
          'auth',
          'login',
        ],
      );
      final request = await client.postUrl(endpoint).timeout(_timeout);
      request.followRedirects = false;
      request.headers.contentType = ContentType.json;
      request.headers.set(HttpHeaders.acceptHeader, 'application/json');
      request.write(jsonEncode({'email': email, 'password': password}));
      final response = await request.close().timeout(_timeout);
      if (response.statusCode == HttpStatus.unauthorized) {
        throw const LoginException(
          'No se pudo iniciar sesión con esas credenciales.',
        );
      }
      if (response.statusCode == HttpStatus.badRequest) {
        throw const LoginException('Revisa tu correo y contraseña.');
      }
      if (response.statusCode == HttpStatus.tooManyRequests) {
        throw const LoginException('Demasiados intentos. Intenta más tarde.');
      }
      if (response.statusCode != HttpStatus.ok) throw _unavailable;

      final body = await response
          .transform(utf8.decoder)
          .join()
          .timeout(_timeout);
      if (jsonDecode(body) case {
        'success': true,
        'data': final Map<String, dynamic> data,
      }) {
        return LoginIdentity.fromJson(data);
      }
      throw _invalidResponse;
    } on IOException {
      throw _unavailable;
    } on TimeoutException {
      throw _unavailable;
    } on FormatException {
      throw _invalidResponse;
    } finally {
      client.close(force: true);
    }
  }

  bool _isAllowedBaseUrl(Uri base) {
    if (base.host.isEmpty ||
        base.userInfo.isNotEmpty ||
        base.hasQuery ||
        base.hasFragment) {
      return false;
    }
    return base.scheme == 'https' ||
        (kDebugMode &&
            base.scheme == 'http' &&
            const {'10.0.2.2', '127.0.0.1', 'localhost'}.contains(base.host));
  }
}
