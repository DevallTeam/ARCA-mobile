import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/app/theme/app_colors.dart';
import 'package:register_help_app/core/catalog/catalog.dart';
import 'package:register_help_app/features/records/presentation/providers/registro_form_provider.dart';
import 'package:register_help_app/features/records/presentation/widgets/step_scaffold.dart';
import 'package:register_help_app/shared/widgets/choice_group.dart';

class StepConsent extends ConsumerWidget {
  const StepConsent({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final consent = ref.watch(registroFormProvider.select((s) => s.consent));
    return StepScaffold(
      title: 'Consentimiento',
      subtitle: 'Léelo en voz alta a la persona',
      icon: Icons.verified_user_outlined,
      children: [
        const InlineNote(
          'Sus datos se usarán solo para organizar la ayuda humanitaria y coordinar con las instituciones de respuesta.',
          icon: Icons.privacy_tip_outlined,
        ),
        SingleChoice(
          label: '¿La persona acepta que se registren sus datos para la atención de la emergencia?',
          required: true,
          options: siNoOptions,
          value: consent,
          onChanged: ref.read(registroFormProvider.notifier).setConsent,
        ),
        if (consent == 'no')
          const InlineNote(
            'Sin consentimiento no se registran datos personales. Cancela este registro.',
            color: AppColors.danger,
            icon: Icons.block,
          ),
      ],
    );
  }
}
