import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:formz/formz.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/core/config/app_env.dart';
import 'package:register_help_app/core/providers/core_providers.dart';
import 'package:register_help_app/core/router/app_routes.dart';
import 'package:register_help_app/features/device/presentation/providers/device_providers.dart';
import 'package:register_help_app/features/device/presentation/providers/profile_form_provider.dart';
import 'package:register_help_app/features/device/presentation/widgets/gps_permission_tile.dart';
import 'package:register_help_app/shared/forms/form_messages.dart';
import 'package:register_help_app/shared/widgets/app_card.dart';
import 'package:register_help_app/shared/widgets/app_text_field.dart';
import 'package:register_help_app/shared/widgets/key_value_row.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final form = ref.watch(profileFormProvider);
    final notifier = ref.read(profileFormProvider.notifier);
    final deviceId = ref.watch(deviceIdProvider);
    final version = ref.watch(appVersionProvider).asData?.value ?? '';
    ref.listen(profileFormProvider.select((s) => s.status), (_, status) {
      if (status.isSuccess) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('Nombre guardado')));
      }
    });
    return Scaffold(
      appBar: AppBar(title: const Text('Ajustes')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
        children: [
          SectionCard(
            title: 'Quién registra',
            icon: Icons.person_outline,
            child: Column(
              children: [
                AppTextField(
                  label: 'Nombre y apellido',
                  initialValue: form.name.value,
                  errorText: form.name.errorText,
                  textCapitalization: TextCapitalization.words,
                  onChanged: notifier.setName,
                ),
                const SizedBox(height: 12),
                FilledButton.tonal(
                  onPressed: form.isSubmitting ? null : notifier.submit,
                  child: const Text('Guardar nombre'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const SectionCard(
            title: 'Ubicación (GPS)',
            icon: Icons.my_location,
            child: GpsPermissionTile(),
          ),
          const SizedBox(height: 12),
          SectionCard(
            title: 'Este dispositivo',
            icon: Icons.phone_android,
            child: Column(
              children: [
                KeyValueRow('ID', deviceId),
                KeyValueRow('Servidor', AppEnv.baseUrl),
                KeyValueRow('Entorno', AppEnv.env),
                KeyValueRow(
                  'Versión',
                  '$version · formulario ${AppEnv.formVersion}',
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SectionCard(
            title: 'Administración',
            icon: Icons.admin_panel_settings_outlined,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Reportes, tablas, gráficos y exportación. Requiere iniciar sesión y conexión a internet.',
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () => context.goNamed(AppRoutes.adminLogin),
                  icon: const Icon(Icons.login),
                  label: const Text('Acceso administrador'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
