import 'dart:async';
import 'dart:collection';

import 'package:chamalo_app/features/auth/domain/login_identity.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SessionState {
  const SessionState({this.identity, this.location, this.role});

  final LoginIdentity? identity;
  final LoginLocation? location;
  final LoginRole? role;
  String? get memberName => identity?.firstName;
}

class SessionController extends Notifier<SessionState> {
  Timer? _expiration;

  @override
  SessionState build() {
    ref.onDispose(() => _expiration?.cancel());
    return const SessionState();
  }

  bool signIn(LoginIdentity identity) {
    final remaining = identity.expiresAt.difference(DateTime.now());
    if (identity.locations.isEmpty || remaining <= Duration.zero) return false;

    _expiration?.cancel();
    _expiration = Timer(remaining, signOut);
    final location = identity.locations.singleOrNull;
    state = SessionState(
      identity: identity,
      location: location,
      role: location?.roles.singleOrNull,
    );
    return true;
  }

  void selectLocation(LoginLocation location) {
    final identity = state.identity;
    if (identity == null || !identity.locations.contains(location)) return;
    state = SessionState(
      identity: identity,
      location: location,
      role: location.roles.singleOrNull,
    );
  }

  void changeLocation() {
    final identity = state.identity;
    if (identity != null && identity.locations.length > 1) {
      state = SessionState(identity: identity);
    }
  }

  void selectRole(LoginRole role) {
    final location = state.location;
    if (location == null || !location.roles.contains(role)) return;
    state = SessionState(
      identity: state.identity,
      location: location,
      role: role,
    );
  }

  void signOut() {
    _expiration?.cancel();
    _expiration = null;
    state = const SessionState();
  }
}

final sessionControllerProvider =
    NotifierProvider<SessionController, SessionState>(SessionController.new);
