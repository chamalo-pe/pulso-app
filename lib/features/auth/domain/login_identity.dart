enum LoginRole {
  member('Socio'),
  trainer('Entrenador');

  const LoginRole(this.label);

  final String label;
}

class LoginLocation {
  const LoginLocation({
    required this.gymId,
    required this.gymName,
    this.branchId,
    this.branchName,
    required this.roles,
  });

  factory LoginLocation.fromJson(Object? json) {
    if (json
        case {
          'gymId': final int gymId,
          'gymName': final String gymName,
          'branchId': final int? branchId,
          'branchName': final String? branchName,
          'roles': final List<Object?> roleCodes,
        }
        when gymId > 0 &&
            (branchId == null
                ? branchName == null
                : branchId > 0 && branchName != null)) {
      return LoginLocation(
        gymId: gymId,
        gymName: gymName,
        branchId: branchId,
        branchName: branchName,
        roles: LoginRole.values
            .where((role) => roleCodes.contains(role.name))
            .toList(growable: false),
      );
    }
    throw const FormatException('Invalid login location');
  }

  final int gymId;
  final String gymName;
  final int? branchId;
  final String? branchName;
  final List<LoginRole> roles;

  String get displayName =>
      branchName == null ? gymName : '$gymName · $branchName';
}

class LoginIdentity {
  const LoginIdentity({
    required this.userId,
    required this.firstName,
    required this.token,
    required this.expiresAt,
    required this.locations,
  });

  factory LoginIdentity.fromJson(Map<String, dynamic> data) {
    if (data
        case {
          'user': {'id': final int userId, 'firstName': final String firstName},
          'token': final String token,
          'expiresAt': final String expiration,
        }
        when userId > 0 && token.isNotEmpty) {
      final expiresAt = DateTime.tryParse(expiration);
      final locationData = data['locations'];
      if (expiresAt != null && expiresAt.isAfter(DateTime.now())) {
        if (locationData != null && locationData is! List<Object?>) {
          throw const FormatException('Invalid login locations');
        }
        final locations = (locationData as List<Object?>? ?? const [])
            .map(LoginLocation.fromJson)
            .where((location) => location.roles.isNotEmpty);
        return LoginIdentity(
          userId: userId,
          firstName: firstName,
          token: token,
          expiresAt: expiresAt,
          locations: List.unmodifiable(locations),
        );
      }
    }
    throw const FormatException('Invalid login identity');
  }

  final int userId;
  final String firstName;
  final String token;
  final DateTime expiresAt;
  final List<LoginLocation> locations;
}
