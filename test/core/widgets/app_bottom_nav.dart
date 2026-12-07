import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flora_app/core/widgets/app_bottom_nav.dart';

void main() {
  testWidgets('tapping an item reports its index', (tester) async {
    int? tapped;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          bottomNavigationBar: AppBottomNav(
            currentIndex: 0,
            onTap: (i) => tapped = i,
          ),
        ),
      ),
    );

    await tester.tap(find.text('Activity'));
    expect(tapped, 3);

    await tester.tap(find.byTooltip('Scan').hitTestable().first);
    expect(tapped, 2);
  });
}
