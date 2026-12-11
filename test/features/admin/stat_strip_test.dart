import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/features/admin/presentation/widgets/stat_strip.dart';

void main() {
  testWidgets(
    'StatStrip no desborda en pantalla angosta y con textos grandes',
    (tester) async {
      tester.view.physicalSize = const Size(320 * 2, 640 * 2);
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          home: MediaQuery(
            data: const MediaQueryData(textScaler: TextScaler.linear(1.3)),
            child: const Scaffold(
              body: StatStrip(
                items: [
                  StatItem(
                    label: 'Registros',
                    value: '1234',
                    icon: Icons.assignment,
                  ),
                  StatItem(label: 'Personas', value: '2', icon: Icons.groups),
                  StatItem(
                    label: 'Organizaciones',
                    value: '2',
                    icon: Icons.apartment,
                  ),
                  StatItem(
                    label: 'Ayuda repetida',
                    value: '0',
                    icon: Icons.repeat,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
      expect(tester.takeException(), isNull);
      expect(find.text('REGISTROS'), findsOneWidget);
    },
  );
}
