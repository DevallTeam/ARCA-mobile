import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:formz/formz.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/core/router/app_routes.dart';
import 'package:register_help_app/features/device/presentation/providers/device_providers.dart';
import 'package:register_help_app/features/device/presentation/providers/profile_form_provider.dart';
import 'package:register_help_app/features/device/presentation/widgets/gps_permission_tile.dart';
import 'package:register_help_app/shared/forms/form_messages.dart';
import 'package:register_help_app/shared/widgets/app_text_field.dart';

/// Primera ejecucion: bienvenida, nombre de quien registra y permiso de GPS.
class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  final _controller = PageController();
  int _index = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _next() async {
    if (_index == 1) {
      await ref.read(profileFormProvider.notifier).submit();
      if (ref.read(profileFormProvider).status !=
          FormzSubmissionStatus.success) {
        return;
      }
    }
    if (_index == 2) {
      await ref
          .read(deviceProfileControllerProvider.notifier)
          .completeOnboarding();
      if (mounted) context.goNamed(AppRoutes.registrar);
      return;
    }
    await _controller.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final form = ref.watch(profileFormProvider);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: _controller,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (i) => setState(() => _index = i),
                children: [
                  const _Slide(
                    icon: Icons.volunteer_activism_rounded,
                    title: 'Registro de ayudas',
                    text: 'Registra a las familias que reciben ayuda, incluso sin internet. Todo se guarda en tu teléfono y se envía solo cuando hay conexión.',
                    bullets: [
                      'Funciona sin internet',
                      'Guarda la ubicación de cada registro',
                      'Sincroniza de forma segura',
                    ],
                  ),
                  _Slide(
                    icon: Icons.badge_outlined,
                    title: '¿Quién registra?',
                    text: 'Tu nombre se guardará en cada registro para saber quién lo hizo.',
                    child: AppTextField(
                      label: 'Nombre y apellido',
                      initialValue: form.name.value,
                      errorText: form.name.errorText,
                      textCapitalization: TextCapitalization.words,
                      prefixIcon: Icons.person_outline,
                      onChanged: ref.read(profileFormProvider.notifier).setName,
                    ),
                  ),
                  const _Slide(
                    icon: Icons.my_location_rounded,
                    title: 'Ubicación',
                    text: 'Cada registro guarda las coordenadas de donde estás. El GPS funciona sin internet. Sin este permiso no podrás guardar registros.',
                    child: GpsPermissionTile(),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      for (var i = 0; i < 3; i++)
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: i == _index ? 26 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: i == _index
                                ? theme.colorScheme.primary
                                : theme.colorScheme.outlineVariant,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  FilledButton(
                    onPressed: form.isSubmitting ? null : _next,
                    child: Text(_index == 2 ? 'Empezar' : 'Continuar'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Slide extends StatelessWidget {
  const _Slide({
    required this.icon,
    required this.title,
    required this.text,
    this.bullets = const [],
    this.child,
  });

  final IconData icon;
  final String title;
  final String text;
  final List<String> bullets;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(28, 32, 28, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            'assets/logo-app.jpg',
            height: 120,
            fit: BoxFit.contain,
            semanticLabel: 'ARCA',
          ),
          const SizedBox(height: 28),
          Text(
            title,
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            text,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              height: 1.4,
            ),
          ),
          if (bullets.isNotEmpty) ...[
            const SizedBox(height: 22),
            for (final b in bullets)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    Icon(
                      Icons.check_circle,
                      color: theme.colorScheme.primary,
                      size: 22,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        b,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
          if (child != null) ...[const SizedBox(height: 28), child!],
        ],
      ),
    );
  }
}
