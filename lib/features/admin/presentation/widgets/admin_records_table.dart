import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/app/theme/app_colors.dart';
import 'package:register_help_app/core/catalog/catalog.dart';
import 'package:register_help_app/core/utils/date_format.dart';
import 'package:register_help_app/features/admin/domain/entities/admin_models.dart';
import 'package:register_help_app/shared/widgets/app_card.dart';

/// Tabla con desplazamiento horizontal y vertical. Tocar una fila abre el detalle.
class AdminRecordsTable extends StatelessWidget {
  const AdminRecordsTable({
    super.key,
    required this.rows,
    required this.onOpen,
  });

  final List<AdminRecordRow> rows;
  final ValueChanged<String> onOpen;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SingleChildScrollView(
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          showCheckboxColumn: false,
          headingRowColor: WidgetStatePropertyAll(
            theme.colorScheme.primaryContainer.withValues(alpha: 0.5),
          ),
          headingTextStyle: theme.textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w800,
          ),
          dataRowMinHeight: 56,
          dataRowMaxHeight: 64,
          columns: const [
            DataColumn(label: Text('Fecha')),
            DataColumn(label: Text('Jefe/a de hogar')),
            DataColumn(label: Text('Documento')),
            DataColumn(label: Text('Cantón')),
            DataColumn(label: Text('Organización')),
            DataColumn(label: Text('Pers.'), numeric: true),
            DataColumn(label: Text('Clasificación')),
            DataColumn(label: Text('Repetido')),
          ],
          rows: [
            for (final r in rows)
              DataRow(
                onSelectChanged: (_) => onOpen(r.id),
                cells: [
                  DataCell(Text(formatDateTime(r.createdAt))),
                  DataCell(
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 200),
                      child: Text(
                        r.jefeNombre,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  DataCell(Text(r.jefeDocNum.isEmpty ? '—' : r.jefeDocNum)),
                  DataCell(Text(labelOf(cantonOptions, r.canton))),
                  DataCell(
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 180),
                      child: Text(
                        r.recibioAyuda ? r.organizacion : 'No recibió ayuda',
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  DataCell(Text('${r.personas}')),
                  DataCell(
                    StatusPill(
                      label: clasificacionLabels[r.clasif] ?? r.clasif,
                      color: AppColors.classif(r.clasif),
                    ),
                  ),
                  DataCell(
                    r.ayudasRecibidas > 1
                        ? StatusPill(
                            label: 'Ayuda ×${r.ayudasRecibidas}',
                            color: AppColors.danger,
                            icon: Icons.repeat,
                          )
                        : r.vecesRegistrado > 1
                        ? StatusPill(
                            label: 'Registro ×${r.vecesRegistrado}',
                            color: AppColors.warning,
                            icon: Icons.content_copy_rounded,
                          )
                        : Text(r.recibioAyuda ? '—' : 'Sin ayuda'),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
