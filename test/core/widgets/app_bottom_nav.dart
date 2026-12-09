import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flora_app/core/widgets/app_bottom_nav.dart';

void main() {
  // Label shown under each item, in the same order as the nav bar.
  const labels = ['Home', 'My Plants', 'Scan', 'Activity', 'Profile'];

  Future<List<int>> pumpNav(WidgetTester tester) async {
    final taps = <int>[];
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          bottomNavigationBar: AppBottomNav(currentIndex: 0, onTap: taps.add),
        ),
      ),
    );
    return taps;
  }

  testWidgets('tapping each item reports its own index', (tester) async {
    final taps = await pumpNav(tester);

    for (var i = 0; i < labels.length; i++) {
      // Scan has a text label that is not tappable, so it is tested below.
      if (labels[i] == 'Scan') continue;

      await tester.tap(find.text(labels[i]));
      expect(taps.last, i, reason: 'Tapping "${labels[i]}" should report $i');
    }
  });

  testWidgets('tapping the raised scan button reports the scan index', (
    tester,
  ) async {
    final taps = await pumpNav(tester);

    await tester.tap(find.byIcon(Icons.center_focus_strong).last);
    expect(taps.last, labels.indexOf('Scan'));
  });
}
