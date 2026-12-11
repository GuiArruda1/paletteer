import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:paletteer/app/app.dart';

void main() {
  testWidgets('App shell renders and switches primary tabs', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: PaletteerApp()));
    await tester.pumpAndSettle();

    expect(find.text('Live Camera Studio'), findsOneWidget);

    await tester.tap(find.text('Library'));
    await tester.pumpAndSettle();
    expect(find.text('Saved palettes will appear here.'), findsOneWidget);

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Preferences and color format defaults.'), findsOneWidget);
  });
}
