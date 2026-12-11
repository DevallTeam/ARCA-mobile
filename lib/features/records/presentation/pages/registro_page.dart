import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:formz/formz.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/core/error/failure.dart';
import 'package:register_help_app/core/providers/location_providers.dart';
import 'package:register_help_app/features/records/presentation/forms/registro_form_state.dart';
import 'package:register_help_app/features/records/presentation/providers/registro_form_provider.dart';
import 'package:register_help_app/features/records/presentation/widgets/registro_bottom_bar.dart';
import 'package:register_help_app/features/records/presentation/widgets/registro_step_view.dart';
import 'package:register_help_app/features/records/presentation/widgets/step_progress.dart';

/// Pantalla principal del registrador: asistente por pasos que funciona sin internet.
class RegistroPage extends ConsumerStatefulWidget {
  const RegistroPage({super.key});

  @override
  ConsumerState<RegistroPage> createState() => _RegistroPageState();
}

class _RegistroPageState extends ConsumerState<RegistroPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _offerDraft());
  }

  Future<void> _offerDraft() async {
    final form = ref.read(registroFormProvider.notifier);
    final s = ref.read(registroFormProvider);
    final pristine =
        s.head.nombres.value.isEmpty && s.step == RegistroStep.consent;
    if (!pristine || !await form.hasDraft() || !mounted) return;
    final resume = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Registro sin terminar'),
        content: const Text(
          'Tienes un registro a medias en este teléfono. ¿Quieres continuarlo?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Descartar'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(minimumSize: const Size(110, 44)),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Continuar'),
          ),
        ],
      ),
    );
    if (resume ?? false) {
      await form.restoreDraft();
    } else {
      await form.discardDraft();
    }
  }

  Future<void> _cancel() async {
    final form = ref.read(registroFormProvider.notifier);
    final started = ref.read(registroFormProvider).step != RegistroStep.consent;
    if (started) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text('¿Cancelar este registro?'),
          content: const Text('Se perderán los datos que ingresaste.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Seguir editando'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(minimumSize: const Size(110, 44)),
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Cancelar registro'),
            ),
          ],
        ),
      );
      if (!(ok ?? false)) return;
    }
    await form.discardDraft();
    await form.startNew();
  }

  Future<void> _onStatus(
    FormzSubmissionStatus? prev,
    FormzSubmissionStatus status,
  ) async {
    final s = ref.read(registroFormProvider);
    if (status.isSuccess) {
      await showModalBottomSheet<void>(
        context: context,
        isDismissible: false,
        enableDrag: false,
        builder: (_) => const _SavedSheet(),
      );
      await ref.read(registroFormProvider.notifier).startNew();
    } else if (status.isFailure) {
      final failure = s.failure;
      if (failure is LocationFailure) {
        await showDialog<void>(
          context: context,
          builder: (_) => _LocationDialog(failure: failure),
        );
      } else if (failure != null) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(failure.message)));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(registroFormProvider.select((s) => s.status), _onStatus);
    final step = ref.watch(registroFormProvider.select((s) => s.step));
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nuevo registro'),
        actions: [
          IconButton(
            tooltip: 'Cancelar registro',
            onPressed: _cancel,
            icon: const Icon(Icons.close_rounded),
          ),
        ],
      ),
      body: Column(
        children: [
          StepProgress(step: step),
          const Expanded(child: RegistroStepView()),
          RegistroBottomBar(onCancel: _cancel),
        ],
      ),
    );
  }
}

class _SavedSheet extends StatelessWidget {
  const _SavedSheet();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.check_circle_rounded,
              size: 64,
              color: theme.colorScheme.primary,
            ),
            const SizedBox(height: 12),
            Text(
              'Registro guardado',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Se guardó en tu teléfono con su ubicación. Se enviará al servidor cuando haya internet.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.add),
              label: const Text('Nuevo registro'),
            ),
          ],
        ),
      ),
    );
  }
}

class _LocationDialog extends ConsumerWidget {
  const _LocationDialog({required this.failure});

  final LocationFailure failure;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AlertDialog(
      icon: const Icon(Icons.location_off_outlined, size: 36),
      title: const Text('No se pudo guardar'),
      content: Text(
        '${failure.message}\n\nLa ubicación es obligatoria en cada registro.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cerrar'),
        ),
        if (failure.canOpenSettings)
          FilledButton(
            style: FilledButton.styleFrom(minimumSize: const Size(130, 44)),
            onPressed: () {
              ref.read(gpsStatusProvider.notifier).openSettings();
              Navigator.pop(context);
            },
            child: const Text('Abrir ajustes'),
          ),
      ],
    );
  }
}
