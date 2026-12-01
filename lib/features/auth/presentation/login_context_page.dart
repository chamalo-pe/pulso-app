import 'package:chamalo_app/features/auth/application/session_controller.dart';
import 'package:chamalo_app/features/auth/domain/login_identity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginContextPage extends ConsumerWidget {
  const LoginContextPage({super.key, this.selectRole = false});

  final bool selectRole;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionControllerProvider);
    final controller = ref.read(sessionControllerProvider.notifier);
    final locations = session.identity?.locations ?? const <LoginLocation>[];
    final location = session.location;
    final roles = location?.roles ?? const <LoginRole>[];
    final canChangeLocation = selectRole && locations.length > 1;
    final title = selectRole ? '¿Cómo quieres ingresar?' : '¿Dónde estás?';

    return Theme(
      data: ThemeData.dark(useMaterial3: true),
      child: Scaffold(
        backgroundColor: const Color(0xFF0B0B0D),
        appBar: AppBar(
          backgroundColor: const Color(0xFF0B0B0D),
          automaticallyImplyLeading: false,
          leading: canChangeLocation
              ? BackButton(onPressed: controller.changeLocation)
              : null,
          title: const Text('PULSO'),
        ),
        body: SafeArea(
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 540),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    selectRole
                        ? location?.displayName ?? ''
                        : 'Elige tu gimnasio o sucursal.',
                    style: const TextStyle(color: Color(0xFFC2C2C6)),
                  ),
                  const SizedBox(height: 24),
                  if (selectRole)
                    for (final role in roles)
                      _AccessOption(
                        label: role.label,
                        icon: role == LoginRole.member
                            ? Icons.person_outline_rounded
                            : Icons.fitness_center_rounded,
                        onPressed: () => controller.selectRole(role),
                      )
                  else
                    for (final availableLocation in locations)
                      _AccessOption(
                        label: availableLocation.displayName,
                        icon: Icons.location_on_outlined,
                        onPressed: () =>
                            controller.selectLocation(availableLocation),
                      ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: controller.signOut,
                    child: const Text('Cerrar sesión'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AccessOption extends StatelessWidget {
  const _AccessOption({
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(9),
      side: const BorderSide(color: Color(0xFF343437)),
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: const Color(0xFF171719),
        shape: shape,
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
          leading: Icon(icon, color: const Color(0xFFFF716A)),
          title: Text(label),
          trailing: const Icon(Icons.chevron_right_rounded),
          onTap: onPressed,
        ),
      ),
    );
  }
}
