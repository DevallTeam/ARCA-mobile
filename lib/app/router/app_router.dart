import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/app/widgets/home_shell.dart';
import 'package:register_help_app/app/widgets/sync_bar.dart';
import 'package:register_help_app/core/router/app_routes.dart';
import 'package:register_help_app/features/admin/presentation/pages/admin_detalle_page.dart';
import 'package:register_help_app/features/admin/presentation/pages/admin_login_page.dart';
import 'package:register_help_app/features/admin/presentation/pages/admin_persona_page.dart';
import 'package:register_help_app/features/admin/presentation/pages/admin_registros_page.dart';
import 'package:register_help_app/features/admin/presentation/pages/admin_repetidas_page.dart';
import 'package:register_help_app/features/admin/presentation/pages/admin_resumen_page.dart';
import 'package:register_help_app/features/admin/presentation/pages/admin_shell.dart';
import 'package:register_help_app/features/admin/presentation/providers/admin_providers.dart';
import 'package:register_help_app/features/device/presentation/pages/onboarding_page.dart';
import 'package:register_help_app/features/device/presentation/pages/settings_page.dart';
import 'package:register_help_app/features/device/presentation/providers/device_providers.dart';
import 'package:register_help_app/features/map/domain/entities/map_entities.dart';
import 'package:register_help_app/features/map/presentation/pages/offline_map_page.dart';
import 'package:register_help_app/features/records/presentation/pages/registro_detalle_page.dart';
import 'package:register_help_app/features/records/presentation/pages/registro_page.dart';
import 'package:register_help_app/features/records/presentation/pages/registros_page.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

final _rootKey = GlobalKey<NavigatorState>(debugLabel: 'root');

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  // El router se reevalua (redirect) cuando cambia el perfil del dispositivo o la sesion admin.
  final refresh = ValueNotifier<int>(0);
  ref
    ..onDispose(refresh.dispose)
    ..listen(deviceProfileControllerProvider, (_, _) => refresh.value++)
    ..listen(adminSessionProvider, (_, _) => refresh.value++);

  return GoRouter(
    navigatorKey: _rootKey,
    initialLocation: AppPaths.registrar,
    refreshListenable: refresh,
    redirect: (context, state) {
      final onboarded = ref
          .read(deviceProfileControllerProvider)
          .onboardingDone;
      final loc = state.matchedLocation;
      if (!onboarded) {
        return loc == AppPaths.onboarding ? null : AppPaths.onboarding;
      }
      if (loc == AppPaths.onboarding) return AppPaths.registrar;
      final admin = ref.read(adminSessionProvider);
      if (loc == AppPaths.adminLogin && admin) return AppPaths.adminResumen;
      if (loc.startsWith('/admin') && loc != AppPaths.adminLogin && !admin) {
        return AppPaths.adminLogin;
      }
      return null;
    },
    routes: [
      GoRoute(
        path: AppPaths.onboarding,
        name: AppRoutes.onboarding,
        builder: (_, _) => const OnboardingPage(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => HomeShell(shell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppPaths.registrar,
                name: AppRoutes.registrar,
                builder: (_, _) => const RegistroPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppPaths.registros,
                name: AppRoutes.registros,
                builder: (_, _) => const RegistrosPage(syncBar: SyncBar()),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppPaths.ajustes,
                name: AppRoutes.ajustes,
                builder: (_, _) => const SettingsPage(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppPaths.mapa,
        name: AppRoutes.mapa,
        parentNavigatorKey: _rootKey,
        builder: (_, state) => OfflineMapPage(args: state.extra! as MapArgs),
      ),
      GoRoute(
        path: '/registro/:id',
        name: AppRoutes.registroDetalle,
        parentNavigatorKey: _rootKey,
        builder: (_, state) =>
            RegistroDetallePage(id: state.pathParameters['id']!),
      ),
      GoRoute(
        path: AppPaths.adminLogin,
        name: AppRoutes.adminLogin,
        builder: (_, _) => const AdminLoginPage(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => AdminShell(shell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppPaths.adminResumen,
                name: AppRoutes.adminResumen,
                builder: (_, _) => const AdminResumenPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppPaths.adminRegistros,
                name: AppRoutes.adminRegistros,
                builder: (_, _) => const AdminRegistrosPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppPaths.adminRepetidas,
                name: AppRoutes.adminRepetidas,
                builder: (_, _) => const AdminRepetidasPage(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/admin/registro/:id',
        name: AppRoutes.adminDetalle,
        parentNavigatorKey: _rootKey,
        builder: (_, state) =>
            AdminDetallePage(id: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/admin/persona/:tipo/:num',
        name: AppRoutes.adminPersona,
        parentNavigatorKey: _rootKey,
        builder: (_, state) => AdminPersonaPage(
          docTipo: state.pathParameters['tipo']!,
          docNum: state.pathParameters['num']!,
        ),
      ),
    ],
  );
}
