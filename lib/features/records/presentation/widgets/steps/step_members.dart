import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/core/catalog/catalog.dart';
import 'package:register_help_app/features/records/presentation/providers/registro_form_provider.dart';
import 'package:register_help_app/features/records/presentation/widgets/person_fields.dart';
import 'package:register_help_app/features/records/presentation/widgets/step_scaffold.dart';
import 'package:register_help_app/shared/forms/form_messages.dart';
import 'package:register_help_app/shared/widgets/app_card.dart';
import 'package:register_help_app/shared/widgets/choice_group.dart';

class StepMembers extends ConsumerWidget {
  const StepMembers({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hayMas = ref.watch(registroFormProvider.select((s) => s.hayMas));
    final members = ref.watch(registroFormProvider.select((s) => s.members));
    final docUses = ref.watch(registroFormProvider.select((s) => s.docUses));
    final repeated = ref.watch(
      registroFormProvider.select((s) => s.duplicatedDocs),
    );
    final form = ref.read(registroFormProvider.notifier);
    return StepScaffold(
      title: 'Miembros del hogar',
      subtitle: 'Otras personas que viven con la familia',
      icon: Icons.groups_outlined,
      children: [
        SingleChoice(
          label: '¿Viven más personas en este hogar?',
          required: true,
          options: siNoOptions,
          value: hayMas.value,
          error: hayMas.errorText,
          onChanged: form.setHayMas,
        ),
        for (final (i, m) in members.indexed)
          SectionCard(
            key: ValueKey('member-$i-${members.length}'),
            title:
                'Persona ${i + 2}${m.nombres.value.trim().isEmpty ? '' : ' · ${m.nombres.value.trim()}'}',
            icon: Icons.person_outline,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PersonFields(
                  value: m,
                  isHead: false,
                  docUses: docUses[m.doc] ?? 0,
                  repeatedInHome: repeated.contains(m.doc),
                  onChanged: (v) => form.updateMember(i, v),
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: () => form.removeMember(i),
                    icon: const Icon(Icons.delete_outline),
                    label: const Text('Quitar persona'),
                    style: TextButton.styleFrom(
                      foregroundColor: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ),
              ],
            ),
          ),
        if (members.isNotEmpty)
          OutlinedButton.icon(
            onPressed: form.addMember,
            icon: const Icon(Icons.person_add_alt_1_outlined),
            label: const Text('Agregar otra persona'),
          ),
      ],
    );
  }
}
