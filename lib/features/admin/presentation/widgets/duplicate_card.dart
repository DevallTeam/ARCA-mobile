import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/app/theme/app_colors.dart';
import 'package:register_help_app/core/catalog/catalog.dart';
import 'package:register_help_app/core/router/app_routes.dart';
import 'package:register_help_app/core/utils/date_format.dart';
import 'package:register_help_app/features/admin/domain/entities/admin_models.dart';
import 'package:register_help_app/shared/widgets/app_card.dart';

/// Persona registrada mas de una vez. Distingue si ademas recibio ayuda mas de una vez.
class DuplicateCard extends StatelessWidget {
  const DuplicateCard({super.key, required this.d});

  final DuplicateRow d;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.pushNamed(
          AppRoutes.adminPersona,
          pathParameters: {'tipo': d.docTipo, 'num': d.docNum},
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                d.nombres,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '${labelOf(docOptions, d.docTipo)} ${d.docNum}',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  StatusPill(
                    label: 'Registrado ${d.registros} veces',
                    color: AppColors.warning,
                    icon: Icons.content_copy_rounded,
                  ),
                  StatusPill(
                    label: switch (d.ayudas) {
                      0 => 'Sin ayuda recibida',
                      1 => 'Recibió ayuda 1 vez',
                      final n => 'Ayuda repetida · $n veces',
                    },
                    color: d.ayudaRepetida
                        ? AppColors.danger
                        : AppColors.success,
                    icon: d.ayudaRepetida
                        ? Icons.repeat
                        : Icons.check_circle_outline,
                  ),
                ],
              ),
              if (d.organizaciones.isNotEmpty) ...[
                const SizedBox(height: 10),
                Text(
                  'Organizaciones: ${d.organizaciones.join(', ')}',
                  style: theme.textTheme.bodyMedium,
                ),
              ],
              Text(
                '${formatDate(d.primera)} → ${formatDate(d.ultima)}',
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
