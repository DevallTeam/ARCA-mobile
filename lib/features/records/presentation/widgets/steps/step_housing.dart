import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/core/catalog/catalog.dart';
import 'package:register_help_app/features/records/presentation/providers/registro_form_provider.dart';
import 'package:register_help_app/features/records/presentation/widgets/step_scaffold.dart';
import 'package:register_help_app/shared/forms/choice.dart';
import 'package:register_help_app/shared/forms/form_messages.dart';
import 'package:register_help_app/shared/widgets/app_text_field.dart';
import 'package:register_help_app/shared/widgets/choice_group.dart';

class StepHousing extends ConsumerWidget {
  const StepHousing({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final h = ref.watch(registroFormProvider.select((s) => s.housing));
    final form = ref.read(registroFormProvider.notifier);
    return StepScaffold(
      title: 'Vivienda y bienes',
      subtitle: 'Estado tras el evento',
      icon: Icons.house_outlined,
      children: [
        SingleChoice(
          label: 'Estado de la vivienda',
          required: true,
          options: danoVivOptions,
          value: h.danoViv.value,
          error: h.danoViv.errorText,
          onChanged: (v) =>
              form.updateHousing((s) => s.copyWith(danoViv: Choice.dirty(v))),
        ),
        SingleChoice(
          label: 'La vivienda es',
          options: tenenciaOptions,
          value: h.tenencia,
          onChanged: (v) => form.updateHousing((s) => s.copyWith(tenencia: v)),
        ),
        SingleChoice(
          label: '¿Dónde está durmiendo la familia ahora?',
          required: true,
          options: ubicOptions,
          value: h.ubic.value,
          error: h.ubic.errorText,
          onChanged: (v) =>
              form.updateHousing((s) => s.copyWith(ubic: Choice.dirty(v))),
        ),
        MultiChoice(
          label: 'Bienes esenciales perdidos',
          options: bienesOptions,
          values: h.bienes,
          noneValue: 'ninguno',
          onChanged: (v) => form.updateHousing((s) => s.copyWith(bienes: v)),
        ),
        AppTextField(
          label:
              'Referencia de la vivienda afectada (sector, calle, cerca de…)',
          initialValue: h.direccion,
          maxLines: 2,
          textCapitalization: TextCapitalization.sentences,
          prefixIcon: Icons.signpost_outlined,
          onChanged: (v) => form.updateHousing((s) => s.copyWith(direccion: v)),
        ),
      ],
    );
  }
}
