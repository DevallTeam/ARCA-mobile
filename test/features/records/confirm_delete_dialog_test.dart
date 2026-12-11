import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/features/records/domain/entities/record_summary.dart';
import 'package:register_help_app/features/records/presentation/widgets/confirm_delete.dart';

/// Regresión: el diálogo vive en el navegador raíz, pero la página en un navegador
/// anidado (pestaña del shell). Cerrar con el context de la página sacaba la
/// página en lugar del diálogo y dejaba la pantalla en negro.
void main() {
  testWidgets('cancelar cierra solo el diálogo, no la página de la pestaña', (
    tester,
  ) async {
    bool? result;
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: Navigator(
            onGenerateRoute: (_) => MaterialPageRoute<void>(
              builder: (_) => Consumer(
                builder: (context, ref, _) => Scaffold(
                  body: Column(
                    children: [
                      const Text('pagina'),
                      TextButton(
                        onPressed: () async =>
                            result = await confirmDeleteRecord(
                              context,
                              ref,
                              'id',
                              SyncStatus.pending,
                            ),
                        child: const Text('borrar'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('borrar'));
    await tester.pumpAndSettle();
    expect(find.text('¿Eliminar registro?'), findsOneWidget);

    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();

    expect(find.text('¿Eliminar registro?'), findsNothing);
    expect(find.text('pagina'), findsOneWidget);
    expect(result, isFalse);
  });
}
