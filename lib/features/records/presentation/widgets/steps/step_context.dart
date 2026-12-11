import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/core/catalog/catalog.dart';
import 'package:register_help_app/features/records/presentation/providers/registro_form_provider.dart';
import 'package:register_help_app/features/records/presentation/widgets/step_scaffold.dart';
import 'package:register_help_app/shared/forms/choice.dart';
import 'package:register_help_app/shared/forms/form_messages.dart';
import 'package:register_help_app/shared/forms/required_text.dart';
import 'package:register_help_app/shared/widgets/app_text_field.dart';
import 'package:register_help_app/shared/widgets/choice_group.dart';
import 'package:register_help_app/shared/widgets/search_select_field.dart';

class StepContext extends ConsumerWidget {
  const StepContext({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = ref.watch(registroFormProvider.select((s) => s.context));
    final form = ref.read(registroFormProvider.notifier);
    return StepScaffold(
      title: 'Dónde se registra',
      subtitle: 'Lugar y evento',
      icon: Icons.place_outlined,
      children: [
        SingleChoice(
          label: 'Evento',
          required: true,
          options: eventoOptions,
          value: c.evento.value,
          error: c.evento.errorText,
          onChanged: (v) =>
              form.updateContext((s) => s.copyWith(evento: Choice.dirty(v))),
        ),
        SingleChoice(
          label: 'Lugar donde se toma el registro',
          required: true,
          options: puntoOptions,
          value: c.punto.value,
          error: c.punto.errorText,
          onChanged: (v) =>
              form.updateContext((s) => s.copyWith(punto: Choice.dirty(v))),
        ),
        if (c.needsSitio)
          AppTextField(
            label: 'Nombre del albergue / punto de atención',
            initialValue: c.sitio,
            prefixIcon: Icons.home_work_outlined,
            textCapitalization: TextCapitalization.sentences,
            onChanged: (v) => form.updateContext((s) => s.copyWith(sitio: v)),
          ),
        SearchSelectField(
          label: 'Cantón de la vivienda afectada',
          options: cantonOptions,
          value: c.canton.value.isEmpty ? null : c.canton.value,
          errorText: c.canton.errorText,
          onChanged: (v) => form.updateContext(
            (s) => s.copyWith(
              canton: Choice.dirty(v),
              parroquia: const Choice.pure(),
            ),
          ),
        ),
        SearchSelectField(
          label: 'Parroquia',
          options: parroquiasDe(c.canton.value),
          value: c.parroquia.value.isEmpty ? null : c.parroquia.value,
          errorText: c.parroquia.errorText,
          enabled: c.canton.value.isNotEmpty,
          disabledHint: 'Primero elige el cantón',
          icon: Icons.map_outlined,
          onChanged: (v) =>
              form.updateContext((s) => s.copyWith(parroquia: Choice.dirty(v))),
        ),
        AppTextField(
          label: 'Comunidad / recinto / barrio',
          initialValue: c.comunidad.value,
          errorText: c.comunidad.errorText,
          textCapitalization: TextCapitalization.words,
          prefixIcon: Icons.holiday_village_outlined,
          onChanged: (v) => form.updateContext(
            (s) => s.copyWith(comunidad: RequiredText.dirty(v)),
          ),
        ),
      ],
    );
  }
}
