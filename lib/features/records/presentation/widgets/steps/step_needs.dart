import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/core/catalog/catalog.dart';
import 'package:register_help_app/features/records/presentation/providers/registro_form_provider.dart';
import 'package:register_help_app/features/records/presentation/widgets/step_scaffold.dart';
import 'package:register_help_app/shared/forms/form_messages.dart';
import 'package:register_help_app/shared/widgets/app_text_field.dart';
import 'package:register_help_app/shared/widgets/choice_group.dart';

class StepNeeds extends ConsumerWidget {
  const StepNeeds({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final n = ref.watch(registroFormProvider.select((s) => s.needs));
    final form = ref.read(registroFormProvider.notifier);
    return StepScaffold(
      title: 'Necesidades inmediatas',
      subtitle: 'Lo que la familia necesita con más urgencia',
      icon: Icons.volunteer_activism_outlined,
      children: [
        MultiChoice(
          label: '¿Qué necesita la familia?',
          required: true,
          options: necOptions,
          values: n.nec.value,
          noneValue: 'ninguna',
          error: n.nec.errorText,
          onChanged: (v) =>
              form.updateNeeds((s) => s.copyWith(nec: s.nec.dirtyWith(v))),
        ),
        AppTextField(
          label: 'Observaciones (opcional)',
          initialValue: n.obs,
          maxLines: 3,
          textCapitalization: TextCapitalization.sentences,
          onChanged: (v) => form.updateNeeds((s) => s.copyWith(obs: v)),
        ),
      ],
    );
  }
}
