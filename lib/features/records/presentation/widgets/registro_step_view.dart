import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/features/records/presentation/forms/registro_form_state.dart';
import 'package:register_help_app/features/records/presentation/providers/registro_form_provider.dart';
import 'package:register_help_app/features/records/presentation/widgets/steps/step_aid.dart';
import 'package:register_help_app/features/records/presentation/widgets/steps/step_consent.dart';
import 'package:register_help_app/features/records/presentation/widgets/steps/step_context.dart';
import 'package:register_help_app/features/records/presentation/widgets/steps/step_head.dart';
import 'package:register_help_app/features/records/presentation/widgets/steps/step_housing.dart';
import 'package:register_help_app/features/records/presentation/widgets/steps/step_livelihood.dart';
import 'package:register_help_app/features/records/presentation/widgets/steps/step_members.dart';
import 'package:register_help_app/features/records/presentation/widgets/steps/step_needs.dart';
import 'package:register_help_app/features/records/presentation/widgets/steps/step_review.dart';

/// Muestra el paso actual. La clave incluye `startedAt` para que los campos se
/// reconstruyan al restaurar un borrador o iniciar un registro nuevo.
class RegistroStepView extends ConsumerWidget {
  const RegistroStepView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final step = ref.watch(registroFormProvider.select((s) => s.step));
    final started = ref.watch(registroFormProvider.select((s) => s.startedAt));
    final child = switch (step) {
      RegistroStep.consent => const StepConsent(),
      RegistroStep.context => const StepContext(),
      RegistroStep.head => const StepHead(),
      RegistroStep.members => const StepMembers(),
      RegistroStep.housing => const StepHousing(),
      RegistroStep.livelihood => const StepLivelihood(),
      RegistroStep.needs => const StepNeeds(),
      RegistroStep.aid => const StepAid(),
      RegistroStep.review => const StepReview(),
    };
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 220),
      transitionBuilder: (c, a) => FadeTransition(opacity: a, child: c),
      child: KeyedSubtree(
        key: ValueKey('${started.microsecondsSinceEpoch}-${step.name}'),
        child: child,
      ),
    );
  }
}
