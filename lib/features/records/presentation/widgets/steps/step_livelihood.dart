import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/core/catalog/catalog.dart';
import 'package:register_help_app/features/records/presentation/providers/registro_form_provider.dart';
import 'package:register_help_app/features/records/presentation/widgets/step_scaffold.dart';
import 'package:register_help_app/shared/forms/choice.dart';
import 'package:register_help_app/shared/forms/form_messages.dart';
import 'package:register_help_app/shared/widgets/choice_group.dart';
import 'package:register_help_app/shared/widgets/search_select_field.dart';

class StepLivelihood extends ConsumerWidget {
  const StepLivelihood({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = ref.watch(registroFormProvider.select((s) => s.livelihood));
    final form = ref.read(registroFormProvider.notifier);
    return StepScaffold(
      title: 'Medio de vida',
      subtitle: 'Actividad económica del hogar',
      icon: Icons.work_outline,
      children: [
        SearchSelectField(
          label: 'Actividad económica principal del hogar',
          options: medioOptions,
          value: l.medio.value.isEmpty ? null : l.medio.value,
          errorText: l.medio.errorText,
          icon: Icons.work_outline,
          onChanged: (v) =>
              form.updateLivelihood((s) => s.copyWith(medio: Choice.dirty(v))),
        ),
        SingleChoice(
          label: 'Afectación a esa actividad',
          required: true,
          options: afMvOptions,
          value: l.afMv.value,
          error: l.afMv.errorText,
          onChanged: (v) => form.updateLivelihood(
            (s) => s.copyWith(
              afMv: Choice.dirty(v),
              perd: v == 'ninguna' ? const [] : s.perd,
            ),
          ),
        ),
        if (l.asksLosses)
          MultiChoice(
            label: 'Pérdidas productivas',
            options: perdOptions,
            values: l.perd,
            noneValue: 'ninguna',
            onChanged: (v) => form.updateLivelihood((s) => s.copyWith(perd: v)),
          ),
      ],
    );
  }
}
