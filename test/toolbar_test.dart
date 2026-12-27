import 'package:flex_color_picker/flex_color_picker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:html_editor_enhanced/html_editor.dart';
import 'package:material_ui/material_ui.dart';
import 'package:numberpicker/numberpicker.dart';

void main() {
  final theme = ThemeData(
    colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.purple, brightness: Brightness.dark),
  );

  Future<void> open(WidgetTester t) async {
    t.view.physicalSize = const Size(1200, 1600);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(MaterialApp(
      theme: theme,
      home: Scaffold(
        body: ToolbarWidget(
          controller: HtmlEditorController(),
          callbacks: null,
          htmlToolbarOptions: const HtmlToolbarOptions(
            toolbarType: ToolbarType.nativeGrid,
            defaultToolbarButtons: [
              StyleButtons(),
              ColorButtons(),
              InsertButtons(),
            ],
          ),
        ),
      ),
    ));
    await t.pumpAndSettle();
    expect(t.takeException(), isNull);
  }

  testWidgets('opens the color picker', (t) async {
    await open(t);
    await t.tap(find.byIcon(Icons.format_color_text));
    await t.pumpAndSettle();
    expect(t.takeException(), isNull);
    expect(find.byType(ColorPicker), findsOneWidget);
  });

  testWidgets('opens the table dialog with the colors of the app theme',
      (t) async {
    await open(t);
    await t.tap(find.byIcon(Icons.table_chart_outlined));
    await t.pumpAndSettle();
    expect(t.takeException(), isNull);
    final picker = t.widget<NumberPicker>(find.byType(NumberPicker).first);
    expect(picker.selectedTextStyle?.color, theme.colorScheme.secondary);
  });

  testWidgets('opens the paragraph style menu', (t) async {
    await open(t);
    await t.tap(find.text('Normal'));
    await t.pumpAndSettle();
    expect(t.takeException(), isNull);
    expect(find.text('Header 1'), findsWidgets);
  });
}
