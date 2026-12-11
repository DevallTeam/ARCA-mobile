import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/features/records/presentation/forms/registro_form_state.dart';

const _stepNames = {
  RegistroStep.consent: 'Consentimiento',
  RegistroStep.context: 'Dónde se registra',
  RegistroStep.head: 'Jefe/a de hogar',
  RegistroStep.members: 'Miembros del hogar',
  RegistroStep.housing: 'Vivienda',
  RegistroStep.livelihood: 'Medio de vida',
  RegistroStep.needs: 'Necesidades',
  RegistroStep.aid: 'Ayuda entregada',
  RegistroStep.review: 'Resumen',
};

/// Barra segmentada con el paso actual.
class StepProgress extends StatelessWidget {
  const StepProgress({super.key, required this.step});

  final RegistroStep step;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final total = RegistroStep.values.length;
    final current = step.index;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              for (var i = 0; i < total; i++)
                Expanded(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    height: 6,
                    margin: EdgeInsets.only(right: i == total - 1 ? 0 : 4),
                    decoration: BoxDecoration(
                      color: i <= current
                          ? theme.colorScheme.primary
                          : theme.colorScheme.outlineVariant.withValues(
                              alpha: 0.6,
                            ),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Paso ${current + 1} de $total · ${_stepNames[step]}',
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
