import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/features/records/domain/usecases/record_usecases.dart';
import 'package:register_help_app/features/records/presentation/providers/records_providers.dart';
import 'package:share_plus/share_plus.dart';

/// Genera el Excel de los registros (locales y sincronizados, con los filtros activos) y abre "Compartir".
class ExportButton extends ConsumerStatefulWidget {
  const ExportButton({super.key});

  @override
  ConsumerState<ExportButton> createState() => _ExportButtonState();
}

class _ExportButtonState extends ConsumerState<ExportButton> {
  bool _busy = false;

  Future<void> _export() async {
    setState(() => _busy = true);
    final messenger = ScaffoldMessenger.of(context);
    final filters = ref.read(recordFiltersControllerProvider);
    final result = await ref.read(exportRecordsUseCaseProvider)(
      ExportParams(null, filters),
    );
    if (!mounted) return;
    setState(() => _busy = false);
    await result.fold(
      (f) async => messenger.showSnackBar(SnackBar(content: Text(f.message))),
      (path) => SharePlus.instance.share(
        ShareParams(files: [XFile(path)], subject: 'Mis registros de ayuda'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_busy) {
      return const Padding(
        padding: EdgeInsets.all(14),
        child: SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      );
    }
    return IconButton(
      tooltip: 'Exportar a Excel',
      onPressed: _export,
      icon: const Icon(Icons.file_download_outlined),
    );
  }
}
