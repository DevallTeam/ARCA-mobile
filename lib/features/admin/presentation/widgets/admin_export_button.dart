import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/features/admin/presentation/providers/admin_providers.dart';
import 'package:share_plus/share_plus.dart';

/// Descarga el Excel del servidor (con los filtros activos) y abre "Compartir".
class AdminExportButton extends ConsumerStatefulWidget {
  const AdminExportButton({super.key});

  @override
  ConsumerState<AdminExportButton> createState() => _AdminExportButtonState();
}

class _AdminExportButtonState extends ConsumerState<AdminExportButton> {
  bool _busy = false;

  Future<void> _export() async {
    setState(() => _busy = true);
    final messenger = ScaffoldMessenger.of(context);
    final result = await ref
        .read(adminUseCasesProvider)
        .exportExcel(ref.read(adminFiltersControllerProvider));
    if (!mounted) return;
    setState(() => _busy = false);
    await result.fold(
      (f) async => messenger.showSnackBar(SnackBar(content: Text(f.message))),
      (path) => SharePlus.instance.share(
        ShareParams(files: [XFile(path)], subject: 'Registro de ayudas'),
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
