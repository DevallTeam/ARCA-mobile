import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/core/router/app_routes.dart';
import 'package:register_help_app/features/admin/presentation/providers/admin_providers.dart';

/// Navegacion inferior del panel de administracion.
class AdminShell extends ConsumerWidget {
  const AdminShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: shell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        onDestinationSelected: (i) =>
            shell.goBranch(i, initialLocation: i == shell.currentIndex),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            selectedIcon: Icon(Icons.insights),
            label: 'Resumen',
          ),
          NavigationDestination(
            icon: Icon(Icons.table_chart_outlined),
            selectedIcon: Icon(Icons.table_chart),
            label: 'Registros',
          ),
          NavigationDestination(
            icon: Icon(Icons.repeat_on_outlined),
            selectedIcon: Icon(Icons.repeat_on),
            label: 'Repetidos',
          ),
        ],
      ),
    );
  }
}

/// Boton de cierre de sesion para las barras del panel.
class AdminLogoutButton extends ConsumerWidget {
  const AdminLogoutButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return IconButton(
      tooltip: 'Cerrar sesión',
      icon: const Icon(Icons.logout),
      onPressed: () async {
        await ref.read(adminSessionProvider.notifier).signOut();
        if (context.mounted) context.goNamed(AppRoutes.ajustes);
      },
    );
  }
}
