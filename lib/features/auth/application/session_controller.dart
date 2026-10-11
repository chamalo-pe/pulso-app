import 'package:flutter_riverpod/flutter_riverpod.dart';

enum SessionStatus { unauthenticated, authenticated }

class SessionState {
  const SessionState({required this.status, this.memberName});

  const SessionState.unauthenticated()
    : status = SessionStatus.unauthenticated,
      memberName = null;

  const SessionState.authenticated()
    : status = SessionStatus.authenticated,
      memberName = 'Socio Chamalo';

  final SessionStatus status;
  final String? memberName;

  bool get isAuthenticated => status == SessionStatus.authenticated;
}

class SessionController extends Notifier<SessionState> {
  @override
  SessionState build() {
    return const SessionState.unauthenticated();
  }

  void signIn() {
    state = const SessionState.authenticated();
  }

  void signOut() {
    state = const SessionState.unauthenticated();
  }
}

final sessionControllerProvider =
    NotifierProvider<SessionController, SessionState>(SessionController.new);
