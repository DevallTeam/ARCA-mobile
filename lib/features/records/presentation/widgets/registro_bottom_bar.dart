import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/features/records/presentation/forms/registro_form_state.dart';
import 'package:register_help_app/features/records/presentation/providers/registro_form_provider.dart';

class RegistroBottomBar extends ConsumerWidget {
  const RegistroBottomBar({super.key, required this.onCancel});

  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final step = ref.watch(registroFormProvider.select((s) => s.step));
    final consent = ref.watch(registroFormProvider.select((s) => s.consent));
    final submitting = ref.watch(
      registroFormProvider.select((s) => s.isSubmitting),
    );
    final form = ref.read(registroFormProvider.notifier);
    final isReview = step == RegistroStep.review;
    final refused = step == RegistroStep.consent && consent != 'si';
    return Container(
      padding: EdgeInsets.fromLTRB(
        20,
        12,
        20,
        12 + MediaQuery.paddingOf(context).bottom * 0,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border(
          top: BorderSide(
            color: Theme.of(context).colorScheme.outlineVariant
                .withValues(alpha: 0.5),
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            if (step != RegistroStep.consent) ...[
              SizedBox(
                width: 120,
                child: OutlinedButton(
                  onPressed: submitting ? null : form.back,
                  child: const Text('Atrás'),
                ),
              ),
              const SizedBox(width: 12),
            ],
            Expanded(
              child: refused
                  ? FilledButton(
                      onPressed: onCancel,
                      child: const Text('Cancelar registro'),
                    )
                  : FilledButton.icon(
                      onPressed: submitting
                          ? null
                          : (isReview ? form.submit : form.next),
                      icon: submitting
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Icon(
                              isReview
                                  ? Icons.save_outlined
                                  : Icons.arrow_forward_rounded,
                            ),
                      label: Text(
                        isReview
                            ? (submitting ? 'Guardando…' : 'Guardar registro')
                            : 'Continuar',
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
