import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/core/catalog/catalog.dart';
import 'package:register_help_app/features/records/presentation/providers/registro_form_provider.dart';
import 'package:register_help_app/features/records/presentation/widgets/delivery_place_field.dart';
import 'package:register_help_app/features/records/presentation/widgets/step_scaffold.dart';
import 'package:register_help_app/shared/forms/form_messages.dart';
import 'package:register_help_app/shared/forms/required_text.dart';
import 'package:register_help_app/shared/widgets/app_text_field.dart';
import 'package:register_help_app/shared/widgets/choice_group.dart';

/// Ayuda entregada. "No recibió ayuda" es excluyente y oculta organizacion y detalle.
class StepAid extends ConsumerWidget {
  const StepAid({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final a = ref.watch(registroFormProvider.select((s) => s.aid));
    final form = ref.read(registroFormProvider.notifier);
    return StepScaffold(
      title: 'Ayuda entregada',
      subtitle: 'Lo que recibe la familia ahora',
      icon: Icons.inventory_2_outlined,
      children: [
        MultiChoice(
          label: 'Tipo de ayuda entregada',
          required: true,
          options: ayudaOptions,
          noneValue: 'ninguna',
          values: a.tipos.value,
          error: a.tipos.errorText,
          onChanged: (v) =>
              form.updateAid((s) => s.copyWith(tipos: s.tipos.dirtyWith(v))),
        ),
        if (a.recibio) ...[
          AppTextField(
            label: 'Organización que entrega la ayuda',
            initialValue: a.organizacion.value,
            errorText: a.organizacion.errorText,
            textCapitalization: TextCapitalization.words,
            prefixIcon: Icons.apartment_outlined,
            onChanged: (v) => form.updateAid(
              (s) => s.copyWith(organizacion: RequiredText.dirty(v)),
            ),
          ),
          AppTextField(
            label: 'Detalle o cantidad (opcional)',
            initialValue: a.detalle,
            maxLines: 2,
            hint: 'Ej. 1 kit de alimentos para 4 personas',
            textCapitalization: TextCapitalization.sentences,
            onChanged: (v) => form.updateAid((s) => s.copyWith(detalle: v)),
          ),
        ] else
          const _NoAidNote(),
        const DeliveryPlaceField(),
      ],
    );
  }
}

class _NoAidNote extends StatelessWidget {
  const _NoAidNote();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            Icons.info_outline_rounded,
            color: theme.colorScheme.onSurfaceVariant,
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Text(
              'Se registra a la familia sin entrega. Puedes indicar dónde desea recibir la ayuda.',
            ),
          ),
        ],
      ),
    );
  }
}
