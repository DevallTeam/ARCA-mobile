import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/features/records/presentation/providers/registro_form_provider.dart';
import 'package:register_help_app/features/records/presentation/widgets/person_fields.dart';
import 'package:register_help_app/features/records/presentation/widgets/step_scaffold.dart';

class StepHead extends ConsumerWidget {
  const StepHead({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final head = ref.watch(registroFormProvider.select((s) => s.head));
    final uses = ref.watch(
      registroFormProvider.select((s) => s.docUses[head.doc] ?? 0),
    );
    final repeated = ref.watch(
      registroFormProvider.select((s) => s.duplicatedDocs.contains(head.doc)),
    );
    return StepScaffold(
      title: 'Jefe/a de hogar',
      subtitle: 'Representante de la familia',
      icon: Icons.person_pin_outlined,
      children: [
        PersonFields(
          value: head,
          isHead: true,
          docUses: uses,
          repeatedInHome: repeated,
          onChanged: ref.read(registroFormProvider.notifier).updateHead,
        ),
      ],
    );
  }
}
