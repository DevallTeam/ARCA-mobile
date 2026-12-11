import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:formz/formz.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/core/router/app_routes.dart';
import 'package:register_help_app/features/admin/presentation/providers/login_form_provider.dart';
import 'package:register_help_app/shared/forms/form_messages.dart';
import 'package:register_help_app/shared/widgets/app_password_field.dart';
import 'package:register_help_app/shared/widgets/app_text_field.dart';

class AdminLoginPage extends ConsumerWidget {
  const AdminLoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(loginFormProvider.select((s) => s.status), (_, status) {
      if (status.isSuccess) context.goNamed(AppRoutes.adminResumen);
    });
    final theme = Theme.of(context);
    final form = ref.watch(loginFormProvider);
    final notifier = ref.read(loginFormProvider.notifier);
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(
          onPressed: () => context.goNamed(AppRoutes.ajustes),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Icon(
                        Icons.admin_panel_settings_outlined,
                        size: 36,
                        color: theme.colorScheme.onPrimaryContainer,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Panel de administración',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Consulta reportes y exporta datos. Requiere conexión a internet.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 28),
                  AppTextField(
                    label: 'Correo',
                    errorText: form.email.errorText,
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: Icons.mail_outline,
                    textInputAction: TextInputAction.next,
                    onChanged: notifier.setEmail,
                  ),
                  const SizedBox(height: 14),
                  AppPasswordField(
                    label: 'Contraseña',
                    errorText: form.password.errorText,
                    onChanged: notifier.setPassword,
                    onSubmitted: (_) => notifier.submit(),
                  ),
                  if (form.status.isFailure && form.failure != null) ...[
                    const SizedBox(height: 14),
                    Text(
                      form.failure!.message,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.error,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: form.isSubmitting ? null : notifier.submit,
                    child: form.isSubmitting
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.5,
                              color: Colors.white,
                            ),
                          )
                        : const Text('Ingresar'),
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
